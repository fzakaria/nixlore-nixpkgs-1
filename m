From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 15:02:04 +0000
Message-ID: <357383.rc1850477568@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1849826857@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1849826857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1850477568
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

> We have 2 redirects files, which means a single hard coded value won't work

Why can't we have executables in the shell for each manual? Don't remember but AFAIK the NixOS manual doesn't even have a devshell currently, and in any case since it lives in a different directory, it may as well have a separate one, where the helper commands are wrapped with the right parameter.

> Which seems to be the 4th command you sent, but it doesn't seem like that's the one you meant from your text; could you clarify?

No, or at most maybe, because removing is a separate thing. I meant something like what I've seen in one of the recent docs PRs where you rename an identifier and change the output location in one commit.


> One composition I can see is with move-content having a flag --identifier-name which would also rename the identifier.

Yes, something like that. Looks a bit cumbersome syntactically, but the semantics is right. It *can* be two helper operations, but if it's a common thing, having one helper operation would be convenient. And since we're generating the suggestions anyway, the only requirement is that the commands have little visual noise while roughly indicating what they're going to do. Otherwise they can be almost arbitrarily obscure.
