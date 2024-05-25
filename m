From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Sat, 25 May 2024 13:50:23 +0000
Message-ID: <313773.rc1614679436@nixpkgs.nixlore.dev>
In-Reply-To: <313773.rc1611445295@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev> <313773.rc1611445295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#discussion_r1614679436
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh
> @@ -1,6 +1,14 @@
> [...]
> +
> +  local cflags_compile_role_var="NIX_CFLAGS_COMPILE${role_post}"
> +  local cflags_compile_role="${!cflags_compile_role_var-}"
> +  export NIX_CFLAGS_COMPILE${role_post}="-F@out@/Library/Frameworks${cflags_compile_role:+ $cflags_compile_role}"
> +
> +  local ldflags_role_var="NIX_LDFLAGS${role_post}"
> +  local ldflags_role="${!ldflags_role_var-}"
> +  export NIX_LDFLAGS${role_post}+="${ldflags_role:+ }@out@/Library/Frameworks/CoreFoundation.framework/CoreFoundation.tbd"

Ah, my bad, did not squint hard enough at the parameter expansion. This is fine.
