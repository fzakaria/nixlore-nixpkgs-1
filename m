From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stepcli: cleanup
Date: Mon, 29 Apr 2024 23:51:59 +0000
Message-ID: <307846.rc1583953495@nixpkgs.nixlore.dev>
In-Reply-To: <307846.rc1583918128@nixpkgs.nixlore.dev>
References: <307846@nixpkgs.nixlore.dev> <307846.rc1583918128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307846#discussion_r1583953495
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-cli/default.nix b/pkgs/tools/security/step-cli/default.nix
> @@ -3,10 +3,11 @@
> [...]
> -
> -buildGoModule rec {
> -  pname = "step-cli";
> +let
>    version = "0.26.1";
> +in
> +buildGoModule {
> +  pname = "step-cli";

Maybe this?
https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec
