From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.telfhash: drop nose dependency
Date: Sat, 27 Jul 2024 00:45:14 +0000
Message-ID: <330005.rc1693710953@nixpkgs.nixlore.dev>
In-Reply-To: <330005.patch.3fafc1a39b8f@nixpkgs.nixlore.dev>
References: <330005@nixpkgs.nixlore.dev> <330005.patch.3fafc1a39b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330005#discussion_r1693710953
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
> @@ -23,22 +23,21 @@ buildPythonPackage rec {
>    # The tlsh library's name is just "tlsh"
>    postPatch = ''
>      substituteInPlace requirements.txt \
> -       --replace "python-tlsh" "tlsh" \
> -       --replace "py-tlsh" "tlsh"
> +       --replace-fail "python-tlsh" "tlsh" \
> +       --replace-fail "py-tlsh" "tlsh" \
> +       --replace-fail "nose>=1.3.7" ""

nits: you can use `pythonRemoveDeps` here.
