From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Improve gradle section
Date: Sat, 08 Feb 2025 12:59:18 +0000
Message-ID: <380165.rc1947764270@nixpkgs.nixlore.dev>
In-Reply-To: <380165.patch.7cf1e81bf127@nixpkgs.nixlore.dev>
References: <380165@nixpkgs.nixlore.dev> <380165.patch.7cf1e81bf127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380165#discussion_r1947764270
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -65,53 +65,24 @@ path printed by `nix-build`).
> [...]
>    mitmCache = gradle.fetchDeps {
> -    pkg = pdftk;
> +    pkg = finalAttrs.finalPackage;
>      data = ./deps.json;
>    };
>  })
>  ```
> -This allows you to `override` any arguments of the `pkg` used for

While I don't strongly oppose the change, the previous way *does* allow you to override arguments using for the update script, so I think `finalPackage` should replace the second option rather than both options.
