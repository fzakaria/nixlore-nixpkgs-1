From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: heed `NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING`
Date: Wed, 09 Apr 2025 18:10:46 +0000
Message-ID: <396373.rc2035882562@nixpkgs.nixlore.dev>
In-Reply-To: <396373.rc2034305336@nixpkgs.nixlore.dev>
References: <396373@nixpkgs.nixlore.dev> <396373.rc2034305336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396373#discussion_r2035882562
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -26,7 +26,7 @@ while (("$n" < "$nParams")); do
>      esac
>  done
> 
> -if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]]; then
> +if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]] && (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then

Every other place in cc-wrapper we extract a bool from an environment variable we use this pattern.
