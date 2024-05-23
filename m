From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Thu, 23 May 2024 10:43:33 +0000
Message-ID: <313773.rc1611452277@nixpkgs.nixlore.dev>
In-Reply-To: <313773.patch.57b36ea5c83a@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev> <313773.patch.57b36ea5c83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#discussion_r1611452277
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh
> @@ -1,9 +1,17 @@
> [...]
> +
>    # gross! many symbols (such as _OBJC_CLASS_$_NSArray) are defined in system CF, but not
>    # in the opensource release
>    # if the package needs private headers, we assume they also want to link with system CF
> -  NIX_LDFLAGS+=" @out@/Library/Frameworks/CoreFoundation.framework/CoreFoundation.tbd"
> +  local ldflags_role_var="NIX_LDFLAGS${role_post}"
> +  local ldflags_role="${!ldflags_role_var-}"
> +  export NIX_LDFLAGS${role_post}+="${ldflags_role:+ }@out@/Library/Frameworks/CoreFoundation.framework/CoreFoundation.tbd"

Same comment re append assignment.
