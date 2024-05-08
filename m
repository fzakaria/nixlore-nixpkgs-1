From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 17:49:55 +0000
Message-ID: <310138.rc1594417411@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1594257060@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1594257060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594417411
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +, fetchurl
> +, dpkg
> +, autoPatchelfHook
> +, libgcc
> +, udev
> +}:
> +stdenv.mkDerivation {
> +  pname = "ultraleap-hand-tracking-service";

I would just go with the upstream naming, which is `ultraleap-hand-tracking-service`. Also this package *does* include the systemd unit file, though we need to patch the binary path in the ExecStart line.
