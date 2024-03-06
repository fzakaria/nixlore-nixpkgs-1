From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Wed, 06 Mar 2024 15:05:04 +0000
Message-ID: <291451.rc1514645748@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511311318@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511311318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1514645748
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, appimageTools
> +, fetchurl
> +
> +}:

The `meta` field of the derivation handles that. Looking at the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms), we can see that we can use `platforms` and `badPlatforms` to explicitly stop Hydra from building the package. Doing an explicit throw may mess with Hydra building it, and I haven't tested if this doesn't work for other platforms. I think we should be worrying about Hydra over people building from nixpkgs directly, since that has more potential impact vs. someone knowledgeable enough to be tinkering from nixpkgs directly.
