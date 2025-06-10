From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Tue, 10 Jun 2025 16:58:09 +0000
Message-ID: <413785.rc2138376819@nixpkgs.nixlore.dev>
In-Reply-To: <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2138376819
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -1,57 +1,17 @@
> [...]
> -  # darwin build
>    undmg,
> +  commandLineArgs ? "",
> +  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
>  }:
> -let
> -  pname = "cursor";
> -  version = "1.0.0";

Leave these in the `let` block so the updater can see them.
