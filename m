From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Wed, 26 Feb 2025 01:48:23 +0000
Message-ID: <383115.rc1970778902@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458268@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1970778902
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
> @@ -1,10 +0,0 @@
> -gradle.projectsLoaded {

The script used to expose the `nixDownloadDeps` task, which would be used by any project that needs to invoke Gradle multiple times to fetch all necessary deps. Since this task has been removed, this is a breaking change for update scripts.
