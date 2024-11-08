From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Fri, 08 Nov 2024 22:03:31 +0000
Message-ID: <353513.rc1835101802@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835101802
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> [...]
> +Several alternatives were considered, a detailed analysis on the trade-offs with each alternative can be found here: https://ethercalc.net/dc4vcnnl8zv0
> +
> +## Redirects system
> +
> +Moving contents around can cause links to break.
> +
> +Since we have our own markdown parser, we can hook into the rendering process to extract all of the metadata around each content identifier.
> +The [mechanism for checking correctness of redirects](./src/nixos_render_docs/redirects.py) takes the collection of identifiers and a static mapping of redirects, validates them against a set of rules, and creates a client-side redirect mapping for each output path, as well as a `_redirects` file for server-side redirects in [Netlify syntax](https://docs.netlify.com/routing/redirects/#syntax-for-the-redirects-file).

```suggestion
The [mechanism for checking correctness of redirects](./src/nixos_render_docs/redirects.py) takes the collection of identifiers and a mapping of the identified content to its historical locations in the output.
It validates them against a set of rules, and creates a client-side redirect mapping for each output file, as well as a `_redirects` file for server-side redirects in [Netlify syntax](https://docs.netlify.com/routing/redirects/#syntax-for-the-redirects-file).
```
