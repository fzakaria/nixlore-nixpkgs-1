From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 09:16:39 +0000
Message-ID: <353513.rc1827414775@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827414775
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -0,0 +1,238 @@
> [...]
> +        for identifier, locations in self._raw_redirects.items():
> +            for location in locations[1:]:
> +                if '#' not in location:
> +                    continue
> +                path, anchor = location.split('#')
> +                if path != redirection_target:
> +                    continue
> +                client_redirects[anchor] = f"{locations[0]}#{identifier}"

TODO for later: compute the relative path between `redirection_target` (maybe a better name: `from`?) and `locations[0]`. otherwise all of this will fall apart once we have files inside different directories
