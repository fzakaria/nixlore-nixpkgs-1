From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Sat, 22 Feb 2025 07:08:28 +0000
Message-ID: <383115.rc1966461085@nixpkgs.nixlore.dev>
In-Reply-To: <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1966461085
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
> @@ -54,7 +54,11 @@ gradleUpdateScript() {
>      runHook preBuild
>      runHook preGradleUpdate
>  
> -    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-nixDownloadDeps}
> +    local verificationFlags=sha256

there should probably be a small comment explaining that this is for fetching all dependencies and not for integrity checking (and is there any reason to use `pgp,sha256` here?)
