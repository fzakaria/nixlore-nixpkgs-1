From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.execnet: adopt; modernize
Date: Tue, 18 Jun 2024 06:50:45 +0000
Message-ID: <319170.rc1643918266@nixpkgs.nixlore.dev>
In-Reply-To: <319170.rc1641977436@nixpkgs.nixlore.dev>
References: <319170@nixpkgs.nixlore.dev> <319170.rc1641977436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319170#discussion_r1643918266
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnet/default.nix b/pkgs/development/python-modules/execnet/default.nix
> @@ -57,11 +57,11 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      description = "Distributed Python deployment and communication";
>      homepage = "https://execnet.readthedocs.io/";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    changelog = "https://github.com/pytest-dev/execnet/blob/v${version}/CHANGELOG.rst";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ getchoo ];

i actually based this off of the order in which they're listed in https://ryantm.github.io/nixpkgs/stdenv/meta/#chap-meta. this obviously isn't an official standard by any means, but imo makes a lot of sense in the context of what the reader actually wants to see and matches many other packages i've seen

regardless, i don't think this should really be a blocker
