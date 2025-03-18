From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Tue, 18 Mar 2025 05:36:53 +0000
Message-ID: <389585.rc2000242498@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2000242498
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,327 @@
> [...]
> +        self.parser.add_argument(
> +            "--commit", action="store_true", help="commit the updated package"
> +        )
> +        self.args = self.parser.parse_args()
> +        self.attribute_path = self.args.attribute
> +        self.target_vscode_version = self._get_nix_vscode_version()
> +        self.current_version = (
> +            os.getenv("UPDATE_NIX_OLD_VERSION")

Should we move this part of the logic in the method  self._get_nix_vscode_extension_version() instead ?
