From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 09:23:21 +0000
Message-ID: <353513.rc1827423089@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827423089
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -0,0 +1,238 @@
> [...]
> +                if '#' not in location:
> +                    continue
> +                path, anchor = location.split('#')
> +                if path != redirection_target:
> +                    continue
> +                client_redirects[anchor] = f"{locations[0]}#{identifier}"
> +
> +        return self._redirects_script.replace('REDIRECTS_PLACEHOLDER', json.dumps(client_redirects))

```suggestion
        return self._redirects_script.replace('REDIRECTS_PLACEHOLDER', json.dumps(client_redirects), sort_keys=True)
```

We should keep the order predictable, otherwise we'll surely run into issues later on. Right now it doesn't show because we're reading in file order and writing in processing order, but who knows how this code will evolve.
