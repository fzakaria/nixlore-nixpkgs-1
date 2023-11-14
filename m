From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Tue, 14 Nov 2023 17:15:48 +0000
Message-ID: <267080.rc1392950799@nixpkgs.nixlore.dev>
In-Reply-To: <267080.rc1390486088@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.rc1390486088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1392950799
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, libgcrypt
> +, openssl
> +, pkg-config
> +, protobuf
> +, protobufc
> +, systemd
> +}:
> +stdenv.mkDerivation rec {

I'm not sure that's wise in this case since the only recursive attributes are `version` and `pname` used in `src` — any overrides to these probably also require changing the hash, i.e. providing a new `src`, in which case the recursive uses will be overridden anyway.
