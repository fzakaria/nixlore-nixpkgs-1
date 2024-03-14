From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 14 Mar 2024 17:15:25 +0000
Message-ID: <294988.rc1525242111@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1525242111
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -344,6 +344,16 @@ applied to the reference:
>  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
>  ```
>  
> +Since the advent of `pkgs/by-name` hierarchy, there is an extra alternative:
> +instead of writing the code above in `all-packages.nix`, the corresponding code

Given the agreement that this is the preferred way to declare these types of packages going forward, can you reword this to fit in the previous paragraph (instead of "A reference shall be created...", reword to fit this text there instead)?

And then we can ellaborate on:
- Existing packages and why they must remain in `all-packages.nix`. I'd go with a note first (`:::{.note}`), but if the text becomes too large, can be a subsection.
- What to do in cases we need to override the package
