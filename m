From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 18 Jul 2024 08:09:33 +0000
Message-ID: <327902.c2235892580@nixpkgs.nixlore.dev>
In-Reply-To: <327902@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#issuecomment-2235892580
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, this file is still not formatted according to the style specified by Nix RFC 166, which is a style that all .nix files in Nixpkgs must adhere to.

To ensure that the Nix expression in this file follows the Nix RFC 116, please format it with pkgs.nixfmt-rfc-style:
$ nix run .#nixfmt-rfc-style -- pkgs/\<your file\>
Or if you do not use flakes,
$ NIX_PATH="nixpkgs=$PWD" nix-shell -p nixfmt-rfc-style --run "nixfmt pkgs/\<your file\>"
