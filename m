From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative.sh: optimize - use multiple cores
Date: Fri, 06 Jun 2025 08:20:41 +0000
Message-ID: <411981.rc2131744287@nixpkgs.nixlore.dev>
In-Reply-To: <411981.patch.c66b12ff9076@nixpkgs.nixlore.dev>
References: <411981@nixpkgs.nixlore.dev> <411981.patch.c66b12ff9076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411981#discussion_r2131744287
X-GitHub-Login: Mic92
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

Do you want to use https://github.com/NixOS/nixpkgs/pull/414284 for this now?
