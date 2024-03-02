From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] config.services.fwknopd: new service
Date: Sat, 02 Mar 2024 20:17:46 +0000
Message-ID: <281877.rc1510031764@nixpkgs.nixlore.dev>
In-Reply-To: <281877.patch.2851bd6258e0@nixpkgs.nixlore.dev>
References: <281877@nixpkgs.nixlore.dev> <281877.patch.2851bd6258e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281877#discussion_r1510031764
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fwknopd.nix b/nixos/modules/services/security/fwknopd.nix
> @@ -0,0 +1,268 @@
> [...]
> +    let renderKeyValue = k: v:
> +          if v != null && v != [] then k + " " + renderValue v + "\n"
> +          else "";
> +        renderValue = v:
> +          let err = t: v: abort
> +            ("toFwknopd: " +
> +             "${t} not supported: ${lib.toPretty {} v}");
> +          in   if lib.isInt      v then toString v

Beautification is ugly.
