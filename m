From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] CoreFoundation: apply hook to correct platform
Date: Sun, 28 Jan 2024 02:56:07 +0000
Message-ID: <284288.rc1468727816@nixpkgs.nixlore.dev>
In-Reply-To: <284288.rc1468519355@nixpkgs.nixlore.dev>
References: <284288@nixpkgs.nixlore.dev> <284288.rc1468519355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284288#discussion_r1468727816
X-GitHub-Login: reckenrode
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

It’s been like that since the hook was introduced. That predates my involvement with nixpkgs by quite a bit. It doesn’t seem like it should be necessary.
