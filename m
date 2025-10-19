From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 15:55:29 +0000
Message-ID: <424188.rc2443374863@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443374863
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,170 @@
> [...]
> +          ProtectHostname = "yes";
> +          ProtectClock = "yes";
> +        };
> +      };
> +      tmpfiles.settings.rustical."${cfg.dataDir}".d = mkIf (cfg.dataDir != "/var/lib/rustical") {
> +        inherit (cfg) user group;
> +
> +        mode = "0755";

It's probably no big deal if you apply the other hardening suggestion with `UMask`, but I assume you don't actually want random users on the system to be able to read the database and other state of the application?

```suggestion
        mode = "0750";
```
