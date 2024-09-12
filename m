From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Thu, 12 Sep 2024 15:46:13 +0000
Message-ID: <341302.rc1757139996@nixpkgs.nixlore.dev>
In-Reply-To: <341302.rc1756874999@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev> <341302.rc1756874999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#discussion_r1757139996
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  withWallet ? true,
> +  withZmq ? true,
> +  zeromq,
> +  util-linux ? null,
> +  Cocoa ? null,
> +}:
> +
> +stdenv.mkDerivation rec {

i didnt really write that rec part, and i do personally try to avoid it

if you look at each commit seperately, youll see the first one is a revert of somebody deleting dogecoin entirely, which is where the rec came from
and the next commit is just updating the version, and disabling upnp
