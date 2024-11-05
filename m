From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Tue, 05 Nov 2024 09:50:06 +0000
Message-ID: <335519.rc1829048848@nixpkgs.nixlore.dev>
In-Reply-To: <335519.rc1811256888@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.rc1811256888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1829048848
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "marqo-ai";
> +    repo = "py-marqo";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-qwGSw6NJJzay1hvSKIkV7ONlrxut196j2pQRCWYI3YI=";
> +  };
> +

In such a case, we can use `pythonRemoveDeps` and remove `urllib3` from dependencies.
