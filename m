From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Tue, 05 Mar 2024 10:58:10 +0000
Message-ID: <293326.rc1512629982@nixpkgs.nixlore.dev>
In-Reply-To: <293326.rc1512617738@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.rc1512617738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1512629982
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ...
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "technitium-dns-server";
> +  version = "12.0.1";
> +
> +  src = fetchurl {
> +    url = "https://download.technitium.com/dns/archive/${version}/DnsServerPortable.tar.gz";

I tried to do that at first -- unsuccessfully. When building from source, one needs to build the dependencies as well. And then I ran into this bug: https://github.com/NixOS/nixpkgs/issues/283430. That's why I resorted to downloading the compiled version.
