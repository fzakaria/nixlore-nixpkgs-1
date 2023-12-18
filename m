From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 18 Dec 2023 19:36:12 +0000
Message-ID: <272380.c1861431165@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1861431165
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents, having worked on and off on [gradle2nix](https://github.com/tadfisher/gradle2nix):

- You can get dependency information (artifact IDs, filenames and hashes) from Gradle itself; I've done it in a couple of ways. 
  - One is via [dependency verification](https://docs.gradle.org/current/userguide/dependency_verification.html), and that's what I do in android-nixpkgs in an [update-locks script](https://github.com/tadfisher/android-nixpkgs/blob/main/nix-android-repo/update-locks.nix).
  - Another way is to use Gradle's build listener facilities to detect configuration resolve events during the build. Gradle has a plugin meant for uploading software bill-of-materials info to GitHub called the [GitHub Dependency Graph Plugin](https://github.com/gradle/github-dependency-graph-gradle-plugin), and I'm currently working on repurposing this code to produce lockfiles that work for producing fixed-output derivations for each dependency. This has the most chance of success, IMO.
- The way this MITM approach is designed probably works fine, but it ignores how Maven repositories work conceptually. The dependencies you specify in a Gradle build script are coordinates into a single Maven "namespace", i.e. the universe of available Maven dependencies, and repositories are kind of like views into this namespace. So if a buildscript specifies `mavenCentral`, then `gradlePluginPortal` in its `repositories` block, for example, Gradle will try each repository in turn for each dependency coordinate. Recording the first URL that returns a 200 will probably work in most cases, but as I have discovered, it does not if there are connectivity issues with the first repository and the second repository does not carry the same dependency versions; or worse, in the case of `gradlePluginPortal`, it mirrors the first repository but rewrites the POM/maven-metadata.xml so you don't have a reliable hash for the metadata. Basically I worry about "works on my machine" issues if you don't try to reproduce what Gradle does when resolving/fetching artifacts.
- Gradle supports more than Maven and HTTP; for example, you can host repositories on S3, and you can have repositories that require authentication. You can pretty easily extract this info from Gradle itself, but I don't think a generic MITM proxy can.
- By resolving every project configuration, this locks/fetches more dependencies than are strictly required for build/check tasks. Ideally you'd run the normal "build" task and only lock what Gradle resolves during that build, so you aren't locking all dependencies for all configurations of all subprojects.

All in all, I think this is a decent approach that probably works fine for nixpkgs, but there are likely going to be issues adapting this to complex projects (e.g. the Kotlin compiler) or out-of-tree projects.
