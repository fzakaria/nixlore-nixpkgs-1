From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Tue, 06 Feb 2024 19:02:29 +0000
Message-ID: <284706.rc1480411151@nixpkgs.nixlore.dev>
In-Reply-To: <284706.rc1480013439@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev> <284706.rc1480013439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#discussion_r1480411151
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

`activatePackage` runs for every build input in your derivation. Its purpose is to configure `PATH` and run setup hooks in the context of your derivation. This means the setup hook is aware of how it's being included in the derivation (either through `buildInputs` or `nativeBuildInput`). That context is lost when you postpone the execution of the hook to `preConfigure`.

I'm not sure why this was originally configured in the `preConfigureHooks`. But I think configuring compiler/linker flags here should be fine. That's what setup hooks are for, no?
