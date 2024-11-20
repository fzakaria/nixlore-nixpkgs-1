From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 12:27:51 +0000
Message-ID: <357383.rc1850233533@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1849826857@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1849826857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1850233533
X-GitHub-Login: GetPsyched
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

One composition I can see is with `move-content` having a flag `--identifier-name` which would also rename the identifier. WDYT, @fricklerhandwerk?
