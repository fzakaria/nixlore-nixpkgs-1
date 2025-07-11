From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .gitattributes: manage CRLF handling
Date: Fri, 11 Jul 2025 15:23:33 +0000
Message-ID: <424336.rc2201011300@nixpkgs.nixlore.dev>
In-Reply-To: <424336.rc2200908522@nixpkgs.nixlore.dev>
References: <424336@nixpkgs.nixlore.dev> <424336.rc2200908522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336#discussion_r2201011300
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitattributes b/.gitattributes
> @@ -18,3 +18,15 @@ nixos/modules/module-list.nix merge=union
> [...]
>  ci/OWNERS linguist-language=CODEOWNERS
> +
> +# Avoid munging line endings when using Git for Windows, and instead keep files
> +# using LF line endings.  This particularly affects scripts committed in the
> +# nixpkgs repository.
> +#
> +# See https://github.com/NixOS/nixpkgs/issues/423762 for historical context.
> +* text=auto eol=lf

Almost, but it's a bit more complicated than that.

On its own, `eol=lf` implies `text` (**not** `text=auto`), and would cause Git to convert CRLF to LF when adding files to the repo _even if those files are binary files_. That would corrupt most binary files that happened to contain the CRLF byte sequence. It has no effect on what happens when a file is added to the working directory (although without any CRLFs in the repo, you probably wouldn't see any in the working directory).

On its own, `text=auto` would mean Git tries to work out if a file is binary or not (I've not checked, but I expect it tests whether the file contains any null bytes). If it's binary, it never does any conversion. If it's text, it'd convert line endings to LF when adding files to the repo, and _might_ convert LF back to CRLF depending on the Git config (generally when using Git for Windows).

The combination means that binary files remain untouched, while text files will always be converted to LF when added to the repo, and will never be converted back to CRLF when being added to the working directory, even if the local Git config (e.g. on Windows) suggests text files should normally have CRLF line endings.
