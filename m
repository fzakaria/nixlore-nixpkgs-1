From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Wed, 21 Aug 2024 14:43:26 +0000
Message-ID: <318279.rc1725183103@nixpkgs.nixlore.dev>
In-Reply-To: <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1725183103
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-rust
> +    wheel
> +  ];
> +
> +  # Fails because nlpo3 module cannot be loaded correctly
> +  doCheck = false;

This is because it loads `nlpo3` from the [$src](https://github.com/PyThaiNLP/nlpo3/tree/nlpo3-python-v1.3.0/nlpo3-python/nlpo3), not from the installed compiled $out.
In this case, you can run `rm -r nlpo3` in the `preCheck` phase.
