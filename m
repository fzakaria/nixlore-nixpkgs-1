From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Tue, 06 Feb 2024 18:40:06 +0000
Message-ID: <284706.rc1480386891@nixpkgs.nixlore.dev>
In-Reply-To: <284706.rc1480013439@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev> <284706.rc1480013439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#discussion_r1480386891
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh
> @@ -1,6 +1,14 @@
> [...]
> +  export NIX_CFLAGS_COMPILE${role_post}="-F@out@/Library/Frameworks${cflags_compile_role:+ $cflags_compile_role}"
> +
> +  local ldflags_role_var="NIX_LDFLAGS${role_post}"
> +  local ldflags_role="${!ldflags_role_var-}"
> +  export NIX_LDFLAGS${role_post}+="${ldflags_role:+ }@out@/Library/Frameworks/CoreFoundation.framework/CoreFoundation.tbd"
>  }
>  
> -preConfigureHooks+=(forceLinkCoreFoundationFramework)

Actually, my description was slightly incorrect. Here's where it's executed:

https://github.com/NixOS/nixpkgs/blob/fec2bb16200119774e6f34e5d1d65d3a5eb7c61f/pkgs/stdenv/generic/setup.sh#L669-L671

`getHostRole` requires `$hostOffset` which is not available in the configuration phase. The setup code needs to run in the scope of `activatePackage`.
