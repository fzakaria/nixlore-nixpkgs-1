From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 08:29:11 +0000
Message-ID: <357383.rc1849836826@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1849826857@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1849826857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849836826
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,86 @@
> [...]
> +    redirects[new_anchor].insert(0, f"{new_path}#{new_anchor}")
> +    return redirects
> +
> +
> +def main():
> +    parser = argparse.ArgumentParser(description="redirects manipulation for nixos manuals")
> +    parser.add_argument("-f", "--file", type=Path)
> +    commands = parser.add_subparsers(dest="command", required=True)

Currently (actually only internally relevant) identifiers and anchors are the same, which is a trade-off for syntactic simplicity. We *could* leverage that to simplify even further and make it something like this:

An identifier `foo` was added, and will render in output file `index.html`:
```bash
add-content foo index.html
```
An identifier `bar` rendered somewhere else before, but will now move to `hello.html`:
```bash
move-content bar hello.html
```
An identifier `x` was rendering to `<something>#x` but is now renamed to `y` and will thus render to `<something>#y`, which requires a client-side redirect.
```bash
rename-identifier x y
```
There's a composition of `move-content` and `rename-identifier`, which we may or may not want as a unit for convenience.

Another thing we've already seen happening is removing an identifier and redirecting its old locations to a new identifier:
```
remove-and-redirect p q
```
This would take all locations of `p` and prepend them to `q`'s locations, and remove the entry for `p`.
