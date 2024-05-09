From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Thu, 09 May 2024 15:33:46 +0000
Message-ID: <310138.rc1595616455@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1594257060@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1594257060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1595616455
X-GitHub-Login: Pandapip1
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

> Also this package does include the systemd unit file, though we need to patch the binary path in the ExecStart line

Fair enough. It just feels weird to depend on `ultraleap-hand-tracking-service`. Also, should the systemd unit file be included without a module to configure or disable it?
