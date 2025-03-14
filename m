From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 12:58:39 +0000
Message-ID: <389585.rc1995515113@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1995515113
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,287 @@
> [...]
> +            print("Already up to date or new version is older!")
> +            sys.exit(0)
> +        print(f"Selected extension version from Marketplace: {new_version}")
> +        self.run_nix_update(new_version)
> +        with open(self.git_commands_file, "a") as file:
> +            file.write(f"   git add {self.override_filename}\n")
> +            file.write(
> +                f"   git commit -m '{self.attribute_path}: {self.current_version} -> {new_version}'\n\n"

I guess git (`gitMinimal`) need to be added in the list of dependencies (at line 2).
