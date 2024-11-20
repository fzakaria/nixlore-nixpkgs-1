From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 08:22:59 +0000
Message-ID: <357383.rc1849826857@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849826857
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

Unless it's needed for testing, I'd wish the user wouldn't have to bother with specifying the redirects file. It could be hard-coded in the repo's development shell for instance, such that in the shell all you'd ever have to do would be something like

```bash
add-content foo index.html#foo
move-content bar hello.html#bar 
rename-identifier x y
```
