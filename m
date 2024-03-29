From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: split router into a separate file and remove `with lib;` antipattern
Date: Fri, 29 Mar 2024 00:14:24 +0000
Message-ID: <296500.rc1543878731@nixpkgs.nixlore.dev>
In-Reply-To: <296500.patch.080c08d3c1d6@nixpkgs.nixlore.dev>
References: <296500@nixpkgs.nixlore.dev> <296500.patch.080c08d3c1d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296500#discussion_r1543878731
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -819,34 +690,33 @@ let
>            '';
>          };
>        };
> -      nodes.client_with_privacy = { pkgs, ... }: with pkgs.lib; {
> +      nodes.client_with_privacy = {

something that i tend to stylistically do is always make nixos modules functions, since there are iirc some nasty edge cases with making them attrsets, but i don't remember exactly what the edge cases were so....... again you can totally ignore this, i am just writing what i am thinking.
