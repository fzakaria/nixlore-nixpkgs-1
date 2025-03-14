From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 14:44:24 +0000
Message-ID: <389585.rc1995712127@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1995712127
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/package.nix b/pkgs/by-name/vs/vscode-extensions-update/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +    text = builtins.readFile ./vscode_extensions_update.py;
> +    executable = true;
> +    destination = "/bin/vscode-extensions-update";
> +    passthru.vscode-extensions-update-script = callPackage ./vscode-extensions-update-script.nix {
> +      vscode-extensions-update = self;
> +    };
> +  };
> +in

Why the let ... in clause ?
