From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Tue, 19 Nov 2024 20:52:15 +0000
Message-ID: <357383.rc1849041502@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849041502
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,86 @@
> [...]
> +    commands = parser.add_subparsers(dest="command", required=True)
> +
> +    add_command = commands.add_parser("add")
> +    add_command.add_argument("element", type=str)
> +
> +    redirect_command = commands.add_parser("redirect")
> +    redirect_command.add_argument("old_path", type=str)
> +    redirect_command.add_argument("new_path", type=str)

I've focused on keeping the commands simple here, but what happens in a case where multiple identifiers are added or renamed? Do we let the user run multiple commands or do we try to handle that case?
