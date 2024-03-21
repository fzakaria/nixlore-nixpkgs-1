From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pretix: Fix pdf generation
Date: Thu, 21 Mar 2024 16:01:23 +0000
Message-ID: <297737.rc1534204552@nixpkgs.nixlore.dev>
In-Reply-To: <297737.patch.bc25c4bd7d2d@nixpkgs.nixlore.dev>
References: <297737@nixpkgs.nixlore.dev> <297737.patch.bc25c4bd7d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297737#discussion_r1534204552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
> @@ -479,7 +479,9 @@ in
>            CapabilityBoundingSet = [ "" ];
>            DevicePolicy = "closed";
>            LockPersonality = true;
> -          MemoryDenyWriteExecute = true;
> +          # Secuity note: This option is incompatible with e.g. JIT execution engines such as
> +          # the lovely java vm that pdftk depends on
> +          MemoryDenyWriteExecute = false;

```suggestion
          MemoryDenyWriteExecute = false; # required by pdftk
```

I don't think we need to explain the option again, and we also shouldn't merge my snarky comment into this.
