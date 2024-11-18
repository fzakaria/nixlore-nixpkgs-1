From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Mon, 18 Nov 2024 10:04:34 +0000
Message-ID: <353392.rc1846230432@nixpkgs.nixlore.dev>
In-Reply-To: <353392.patch.93b0565dd223@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.patch.93b0565dd223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1846230432
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/greatscottgadgets/cynthion/releases/tag/${version}";
> +    description = "Python package and utilities for the Great Scott Gadgets Cynthion USB Test Instrument";
> +    homepage = "https://github.com/greatscottgadgets/cynthion";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ carlossless ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

`buildPythonPackage` sets `meta.platforms = lib.platforms.unix` by default.
Is there any reason to limit it to linux and darwin only?
