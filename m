From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .gitattributes: manage CRLF handling
Date: Sat, 09 Aug 2025 10:24:10 +0000
Message-ID: <424336.rc2264647997@nixpkgs.nixlore.dev>
In-Reply-To: <424336.patch.0296ededd054@nixpkgs.nixlore.dev>
References: <424336@nixpkgs.nixlore.dev> <424336.patch.0296ededd054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336#discussion_r2264647997
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitattributes b/.gitattributes
> @@ -18,3 +18,28 @@ nixos/modules/module-list.nix merge=union
> [...]
> +# - `text=auto` means "Git should try to work out if this file is a text file.
> +#   If it is, it should do the line-ending munging as for `text`, and if it
> +#   isn't, it should leave the file alone."
> +# - `eol=lf` or `eol=crlf` means "Ignore any local configuration about how line
> +#   endings normally work on this platform. This file should always and only
> +#   have LF line endings in the repo (so if there's a CR in the repo, it's
> +#   meant to be there in addition to any end-of-line mark), and the selected
> +#   attribute is how the file should appear in the working directory.

```suggestion
# - `eol=lf` means "Ignore any local configuration about how line
#   endings normally work on this platform. This file should always and only
#   have LF line endings in the repo (so if there's a CR in the repo, it's
#   meant to be there in addition to any end-of-line mark), and the selected
#   attribute is how the file should appear in the working directory."
```

I think we don't need to mention `eol=crlf` since we are not using it. Also the double quote at the end is missing.
