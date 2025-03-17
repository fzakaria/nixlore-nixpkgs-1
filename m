From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 11:52:47 +0000
Message-ID: <389585.rc1998568934@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998568934
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +            version = new_version if i == 0 else "skip"
> +            self.run_nix_update(version, system)
> +
> +
> +if __name__ == "__main__":
> +    if not os.path.exists("nixos/release.nix"):
> +        print("Please run this script in the nixpkgs root directory.", file=sys.stderr)
> +        sys.exit(1)

I would check this inside `VSCodeExtensionUpdater.__init__` and add a flag to skip the check
