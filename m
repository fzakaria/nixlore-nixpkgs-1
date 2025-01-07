From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 07 Jan 2025 15:06:03 +0000
Message-ID: <371541.rc1905593749@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1905593749
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
> @@ -39,9 +44,19 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  '';
> +  preCheck =
> +    ''
> +      export HOME=$TEMPDIR
> +    ''
> +    # Disable some tests when building with beancount2
> +    + (
> +      if !isBeancount3 then

`lib.optionalString` can simplify the code
