From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Sat, 03 May 2025 13:14:15 +0000
Message-ID: <381375.rc2072392988@nixpkgs.nixlore.dev>
In-Reply-To: <381375.patch.5acdacbfcf56@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.patch.5acdacbfcf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r2072392988
X-GitHub-Login: flokli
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

Is using the RuntimeDirectory the right call? These files will be automatically removed whenever the service is stopped/restarted. I'd probably put it in StateDirectory= instead, and suggest how tmpfiles can be used to remove older files if desired.
