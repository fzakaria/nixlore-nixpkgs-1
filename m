From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-source-version: escape ampersand in new url
Date: Thu, 15 May 2025 16:15:24 +0000
Message-ID: <407260.rc2091550261@nixpkgs.nixlore.dev>
In-Reply-To: <407260.patch.d57de41bd2b1@nixpkgs.nixlore.dev>
References: <407260@nixpkgs.nixlore.dev> <407260.patch.d57de41bd2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407260#discussion_r2091550261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -229,10 +229,11 @@ if [[ -n "$newUrl" ]]; then
>          die "Couldn't evaluate source url from '$attr.$sourceKey'!"
>      fi
>  
> -    # Escape regex metacharacter that are allowed in store path names
> -    oldUrlEscaped=$(echo "$oldUrl" | sed -re 's|[${}.+?]|\\&|g')
> +    # Escape regex metacharacter that may appear in URLs
> +    oldUrlEscaped=$(echo "$oldUrl" | sed -re 's|[${}.+?\[]|\\&|g')
> +    newUrlEscaped=$(echo "$newUrl" | sed -re 's|&|\\&|g')

I believe these are the full set of characters that need escaping with [BRE syntax](https://www.gnu.org/software/sed/manual/html_node/BRE-syntax.html#BRE-syntax) (`|` because it is used as separator):

```suggestion
    oldUrlEscaped=$(echo "$oldUrl" | sed -e 's|[*.^$[\|]|\\&|g')
    newUrlEscaped=$(echo "$newUrl" | sed -e 's|[&\|]|\\&|g')
```
