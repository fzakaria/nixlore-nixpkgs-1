From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 09:08:02 +0000
Message-ID: <383115.rc1973170132@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966460435@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966460435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1973170132
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
> @@ -54,7 +54,11 @@ gradleUpdateScript() {
> [...]
>      runHook preGradleUpdate
>  
> -    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-nixDownloadDeps}
> +    local verificationFlags=sha256
> +    if [ -f gradle/verification-metadata.xml ]; then
> +        verificationFlags="pgp,sha256"
> +    fi
> +    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:---write-verification-metadata $verificationFlags}

See my comment [here](https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1973169150). I've changes the code to explicitly run `help`.
