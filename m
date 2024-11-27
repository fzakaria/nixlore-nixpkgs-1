From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:31:15 +0000
Message-ID: <357383.rc1860310657@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860310657
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,134 @@
> [...]
> +
> +    remove_redirect_cmd = commands.add_parser("remove-and-redirect")
> +    remove_redirect_cmd.add_argument("identifier", type=str)
> +    remove_redirect_cmd.add_argument("new_location", type=str)
> +
> +    args = parser.parse_args()
> +
> +    with open("@redirects_file@") as file:

It would be great if the script worked standalone without patching. In principle this can be passed as a mandatory flag, and then in the shell we create a wrapper that specifies the argument to be the right thing.
