From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Thu, 23 May 2024 18:40:43 +0000
Message-ID: <313773.rc1612156098@nixpkgs.nixlore.dev>
In-Reply-To: <313773.rc1611451143@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev> <313773.rc1611451143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#discussion_r1612156098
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

I'm not sure if that's actually possible. In the snippet above "forceLinkCoreFoundationFramework" and "getHostRole" are literal strings appended to an array.

Though I can't think of any reason why `forceLinkCoreFoundationFramework` would need to run specifically in the `configure` phase. All it does is append compiler/linker flags. These flags can be set at any point before the build phase. They could even be set in the `.drv` itself.
