From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative.sh: optimize - use multiple cores
Date: Fri, 06 Jun 2025 15:49:48 +0000
Message-ID: <411981.rc2132443107@nixpkgs.nixlore.dev>
In-Reply-To: <411981.rc2131744287@nixpkgs.nixlore.dev>
References: <411981@nixpkgs.nixlore.dev> <411981.rc2131744287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411981#discussion_r2132443107
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -1,37 +1,35 @@
>  # symlinks are often created in postFixup
>  # don't use fixupOutputHooks, it is before postFixup
> -postFixupHooks+=(_makeSymlinksRelativeInAllOutputs)
> +if [[ -z "${dontRewriteSymlinks-}" ]]; then
> +  postFixupHooks+=(_makeSymlinksRelative)

Done
