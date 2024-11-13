From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Wed, 13 Nov 2024 11:49:24 +0000
Message-ID: <353513.rc1840117812@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1840107847@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1840107847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1840117812
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -0,0 +1,172 @@
> [...]
> +          - Keys of the redirects mapping must correspond to some identifier in the source
> +          - All historical content locations must correspond to exactly one identifier
> +          - Identifiers must not be identical to any historical location's anchor of the same output path
> +          - The first element of an identifier's redirects list must denote its current location.
> +        """
> +        xref_targets = {}
> +        for id, target in initial_xref_targets.items():
> +            if id.startswith("opt-") or id.startswith("auto-generated-"):

```suggestion
            if id.startswith("opt-") or id.startswith("auto-generated-") or id.startswith("function-library-"):
```

We probably want to catch those, too. Not sure if this removes too much, because I can't grep out of the code if there are such identifiers created manually. Very likely not, since it's [created by nixdoc](https://github.com/nix-community/nixdoc/blob/4fa541a7b270a255caf6bbceeb29d919e6e66704/src/commonmark.rs#L164), but we have to hope that noone wanted to be clever.
