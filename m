From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] config.services.fwknopd: new service
Date: Sat, 20 Jul 2024 21:44:53 +0000
Message-ID: <281877.rc1685540561@nixpkgs.nixlore.dev>
In-Reply-To: <281877.rc1510031764@nixpkgs.nixlore.dev>
References: <281877@nixpkgs.nixlore.dev> <281877.rc1510031764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281877#discussion_r1685540561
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

To be honest, yes. But there are more serious things to worry.
