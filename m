From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Tue, 06 Feb 2024 16:32:51 +0000
Message-ID: <284706.rc1480184385@nixpkgs.nixlore.dev>
In-Reply-To: <284706.rc1479993654@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev> <284706.rc1479993654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#discussion_r1480184385
X-GitHub-Login: szlend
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

No, `${ldflags_role:+ }` only prepends a space if the variable is not empty. It doesn't include the content of the variable. It's probably not necessary and we could always include an extra space to simplify it. I just tried to keep the functionality as close as possible to the original.
