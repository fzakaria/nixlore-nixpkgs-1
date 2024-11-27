From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:23:22 +0000
Message-ID: <357383.rc1860291142@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860291142
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,134 @@
> [...]
> +        elif args.command == "rename-identifier":
> +            redirects = rename_identifier(redirects, args.old_identifier, args.new_identifier)
> +            print(f"Renamed identifier from {args.old_identifier} to {args.new_identifier}")
> +
> +        elif args.command == "remove-and-redirect":
> +            if "#" not in args.new_location:
> +                print("New location must include an identifier (format: path#identifier)")
> +                exit(1)

This input parsing ([not validation](https://lexi-lambda.github.io/blog/2019/11/05/parse-don-t-validate/)!) should be in the business logic and throw a self-descriptive exception
