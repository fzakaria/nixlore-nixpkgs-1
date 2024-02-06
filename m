From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Tue, 06 Feb 2024 15:07:24 +0000
Message-ID: <284706.rc1479993654@nixpkgs.nixlore.dev>
In-Reply-To: <284706.patch.1d8c2f118c35@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev> <284706.patch.1d8c2f118c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#discussion_r1479993654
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

Isn't this appending the entire value of `NIX_LDFLAGS${role_post}` again? Do we want to be outright setting the variable here or keep it to just appending the CoreFoundation.tbd path?
