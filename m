From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xgi: init at 0.10
Date: Fri, 25 Apr 2025 22:42:52 +0000
Message-ID: <400191.rc2060971789@nixpkgs.nixlore.dev>
In-Reply-To: <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev> <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191#discussion_r2060971789
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  # propogating from matplotlib. see matplotlib/default.nix.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "xgi" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${
> +      builtins.replaceStrings [ "." ] [ "" ] version

Unfortunately, this does not work due to the `with lib;` causing `lib.version` to be used. Can you remove the `with lib;` from meta block?
