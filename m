From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objection init at 1.11.0
Date: Thu, 25 Jan 2024 14:46:28 +0000
Message-ID: <283590.rc1466483191@nixpkgs.nixlore.dev>
In-Reply-To: <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
References: <283590@nixpkgs.nixlore.dev> <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283590#discussion_r1466483191
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,43 @@
> +{ lib, python3, fetchFromGitHub, frida-tools, litecli }:
> +
> +with python3.pkgs;

`with` statement at the top level should be avoided, since it can cause inadvertent calls to another package.
