From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] issurge: init at 1.2.0
Date: Fri, 23 May 2025 20:00:04 +0000
Message-ID: <410164.rc2105338084@nixpkgs.nixlore.dev>
In-Reply-To: <410164.patch.111db677c623@nixpkgs.nixlore.dev>
References: <410164@nixpkgs.nixlore.dev> <410164.patch.111db677c623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410164#discussion_r2105338084
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/issurge/package.nix b/pkgs/by-name/is/issurge/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    docopt
> +    rich
> +  ];
> +
> +  buildInputs = with pkgs; [

DO NOT use `pkgs` as a top arg. Instead, add the individual packages to the args at the top of the file.
```suggestion
  buildInputs = [
```
