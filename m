From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Thu, 23 May 2024 18:29:21 +0000
Message-ID: <313773.rc1612144038@nixpkgs.nixlore.dev>
In-Reply-To: <313773.rc1611452947@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev> <313773.rc1611452947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#discussion_r1612144038
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh
> @@ -1,9 +1,17 @@
> [...]
> +
> +  local cflags_compile_role_var="NIX_CFLAGS_COMPILE${role_post}"
> +  local cflags_compile_role="${!cflags_compile_role_var-}"
> +  export NIX_CFLAGS_COMPILE${role_post}="-F@out@/Library/Frameworks${cflags_compile_role:+ $cflags_compile_role}"
> +
>    # gross! many symbols (such as _OBJC_CLASS_$_NSArray) are defined in system CF, but not
>    # in the opensource release
>    # if the package needs private headers, we assume they also want to link with system CF

I'm not actually sure, but it will be dropped in #284629 anyway. Imo out of scope for this PR.
