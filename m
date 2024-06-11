From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Tue, 11 Jun 2024 14:51:54 +0000
Message-ID: <311189.rc1635032204@nixpkgs.nixlore.dev>
In-Reply-To: <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1635032204
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -0,0 +1,27 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +with lib; let

Maybe you could try to avoid file-wide `with lib` statements? Either inheriting the functions you are using, or accessing them directly using `lib.<fun>` would be better.
