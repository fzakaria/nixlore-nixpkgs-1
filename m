From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 12 Jun 2025 05:27:28 +0000
Message-ID: <413785.rc2141743616@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2138376819@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2138376819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2141743616
X-GitHub-Login: Zaczero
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

If we are talking about the **update.sh** script, I believe I tested the update functionality and it worked fine. The version is extracted from the Nix package attribute:

```
currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')
```
