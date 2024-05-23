From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Thu, 23 May 2024 10:42:33 +0000
Message-ID: <313773.rc1611451143@nixpkgs.nixlore.dev>
In-Reply-To: <313773.patch.57b36ea5c83a@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev> <313773.patch.57b36ea5c83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#discussion_r1611451143
X-GitHub-Login: toonn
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

You mentioned somewhere this change was necessary to keep `role_post` in scope?

When do hooks run without such assignment and might we want to just pass the value in to keep it in scope? `preConfigureHooks+=(forceLinkCoreFoundationFramework getHostRole)` or something?
