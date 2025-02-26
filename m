From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Wed, 26 Feb 2025 01:54:11 +0000
Message-ID: <383115.rc1970782381@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966460435@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966460435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1970782381
X-GitHub-Login: chayleaf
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

No, [Gradle docs](https://docs.gradle.org/6.4/userguide/dependency_verification.html) explicitly mention that the default task is used by default:

> 

> There are dependencies that Gradle *cannot* discover this way. In particular, you will notice that the CLI above uses the `help` task. If you don’t specify any task, **Gradle will automatically run the default task** and generate a configuration file at the end of the build too.

So it makes sense to use the user-provided tasks instead of the default one.
