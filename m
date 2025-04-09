From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: heed `NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING`
Date: Wed, 09 Apr 2025 01:39:59 +0000
Message-ID: <396373.rc2034305336@nixpkgs.nixlore.dev>
In-Reply-To: <396373.patch.2a23ed26a92c@nixpkgs.nixlore.dev>
References: <396373@nixpkgs.nixlore.dev> <396373.patch.2a23ed26a92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396373#discussion_r2034305336
X-GitHub-Login: lf-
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

iirc (()) has some weird command injection semantics where that particular quoting can execute shell commands. not a security concern here; it's just sus bash functionality in general. is there a particular reason we're using it here instead of just comparing not-equal to 0?

https://yossarian.net/til/post/some-surprising-code-execution-sources-in-bash
