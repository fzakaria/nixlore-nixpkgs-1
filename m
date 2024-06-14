From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Fri, 14 Jun 2024 15:44:26 +0000
Message-ID: <319053.rc1640014116@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1639803590@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1639803590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1640014116
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr/default.nix b/pkgs/development/python-modules/rapidocr/default.nix
> @@ -0,0 +1,158 @@
> +backendId:

We should have one file per package.
The python library is often broken, so we set attributes like `disabled` and `meta.broken`, and I don't want to put another condition, backend. `paddlepaddle` is an example.

Monorepo packages, for example `opentelemetry`, could share the same version, src, etc.
It may be more duplicated than the current programmatic one, and it may be uglier, depending on your preference, but for future maintenance, this is the way to go.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/opentelemetry-api/default.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/opentelemetry-sdk/default.nix
