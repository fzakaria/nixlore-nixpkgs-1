From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update fetchzip docs, add examples and follow conventions
Date: Tue, 09 Apr 2024 08:00:09 +0000
Message-ID: <302692.rc1557157813@nixpkgs.nixlore.dev>
In-Reply-To: <302692.patch.e67c738314a9@nixpkgs.nixlore.dev>
References: <302692@nixpkgs.nixlore.dev> <302692.patch.e67c738314a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302692#discussion_r1557157813
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -519,15 +519,80 @@ See [](#chap-pkgs-fetchers-caveats) for more details on how to work with the `ha
>  
>  ## `fetchzip` {#sec-pkgs-fetchers-fetchzip}
>  
> -Downloads content from a given URL (which is assumed to be an archive), and decompresses the archive for you, making files and directories directly accessible.
> +Returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL (assumed to be an archive), and decompresses the content for you, making files and directories directly accessible.
>  `fetchzip` can only be used with archives.

Would be interesting to know what kind of archives are supported upfront.

- https://github.com/nixos/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1040

just from looking in the source I'd say:

*.tar.xz, *.tar.lzma, *.txz, *.tar, *.tar.*, *.tgz, *.tbz2 and *.tbz

So for me it looks like *.zip file is actually not supported by default. (Saw you linked to stdenv section below)

Maybe we could make the sentence below stand out more, so it is more obvious which formats are supported?
