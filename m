From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Mon, 05 May 2025 08:07:14 +0000
Message-ID: <381375.rc2073014986@nixpkgs.nixlore.dev>
In-Reply-To: <381375.rc2072392988@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.rc2072392988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r2073014986
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dump1090-fa.nix b/nixos/modules/services/misc/dump1090-fa.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = lib.escapeShellArgs (
> +          [
> +            (lib.getExe cfg.package)
> +            "--net"
> +            "--write-json"
> +            "%t/dump1090-fa"

I don't have strong opinions here but:
- those files are temporary however, I don't know exactly if the entries in the produced json get invalidated or directly removed after a while that the receiver is not receiving them anymore
- it was taken from the [upstream module](https://github.com/flightaware/dump1090/blob/32235b28a0c7d25379650ecf159eb14d26d65be4/debian/dump1090-fa.service#L13)

Honestly I would leave it as it is but I refer to your opinion.
