From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 01:32:38 +0000
Message-ID: <378966.rc1951849847@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1951849847
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,81 @@
> [...]
> +        DynamicUser = true;
> +        Restart = "always";
> +        RestartSec = "10s";
> +        ExecStart = lib.getExe cfg.package;
> +      };
> +      environment = {
> +        APP_PORT = toString cfg.port;
> +        APP_ALERTMANAGER_SECRET = lib.fileContents cfg.secretFile;

Won't this leak the secret into the store? Does this even work if we're doing a pure build and `secretFile` is not in the store (your test below uses `pkgs.writeText`, so `secretFile` *is* in the store).

I'd expect us to instead read this at runtime with a combination of `LoadCredential` and `export`. You can see an example of this [here](https://github.com/NixOS/nixpkgs/blob/fa648b2835f6cc0e77bd3b246cf8c80f126f0139/nixos/modules/services/networking/syncplay.nix#L293) and [here](https://github.com/NixOS/nixpkgs/blob/fa648b2835f6cc0e77bd3b246cf8c80f126f0139/nixos/modules/services/networking/syncplay.nix#L304).

Same question for `MATRIX_TOKEN` below. Is that also a secret?

(If one or both of these are not secrets, then I think we could change the type on them to `lib.types.pathInStore`)
