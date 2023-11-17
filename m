From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withCompressInstall flag
Date: Fri, 17 Nov 2023 12:25:48 +0000
Message-ID: <267946.rc1397211752@nixpkgs.nixlore.dev>
In-Reply-To: <267946.rc1397042846@nixpkgs.nixlore.dev>
References: <267946@nixpkgs.nixlore.dev> <267946.rc1397042846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267946#discussion_r1397211752
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -213,6 +215,8 @@ mkDerivation (finalAttrs: {
>    ] ++ lib.optionals srcRepo [
>      autoreconfHook
>      texinfo
> +  ] ++ lib.optionals withCompressInstall [
> +    gzip

[You're right](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md?plain=1#L172). I'll remove that then; thanks for giving me the words to look this up
