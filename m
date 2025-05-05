From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Mon, 05 May 2025 08:50:56 +0000
Message-ID: <381375.rc2073077315@nixpkgs.nixlore.dev>
In-Reply-To: <381375.rc2072392988@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.rc2072392988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r2073077315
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

Yeah, looking at https://github.com/flightaware/dump1090/blob/32235b28a0c7d25379650ecf159eb14d26d65be4/README-json.md?plain=1#L94 and some of the paragraphs above, these are somewhat short-lived and encouraged to live "in RAM". So putting it in the runtime directory is fine :+1:
