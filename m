From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Wed, 13 Nov 2024 11:43:18 +0000
Message-ID: <353513.rc1840107847@nixpkgs.nixlore.dev>
In-Reply-To: <353513.patch.4285cd58c8d9@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.patch.4285cd58c8d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1840107847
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
            # filter out automatically generated identifiers from module options and library documentation
            if id.startswith("opt-") or id.startswith("auto-generated-"):
```
