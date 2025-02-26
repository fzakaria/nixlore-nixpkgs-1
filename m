From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Wed, 26 Feb 2025 16:36:59 +0000
Message-ID: <383115.rc1971949058@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458268@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1971949058
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
> @@ -1,10 +0,0 @@
> -gradle.projectsLoaded {

> Can you elaborate some more what kind of problem you see for out-of-tree projects? As far as I can tell the Gradle build support does not give access to the init script directly. How would an out-of-tree project be using this?

The changes you had to make to jabref is good example of what @chayleaf is describing.

You had the context to know `gradle nixDownloadDeps` should've been replaced with `gradle --write-verification-metadata sha256`, but anyone who's still calling `gradle nixDownloadDeps` out of tree will now unexpectedly have their update scripts fail without a good explanation of how to fix it.
