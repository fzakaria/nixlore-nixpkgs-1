From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Fri, 19 Jan 2024 00:06:45 +0000
Message-ID: <281871.rc1458113646@nixpkgs.nixlore.dev>
In-Reply-To: <281871.patch.4133bb1bb082@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev> <281871.patch.4133bb1bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458113646
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -0,0 +1,254 @@
> [...]
> +        description = "Suwayomi Daemon user";
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}/.local/share/Tachidesk' 0700 ${cfg.user} ${cfg.group} - -"
> +    ];

Optional: there's a new neat API for tmpfiles that isn't heavily used yet. Would you like to be an early adopter?

```suggestion
    systemd.tmpfiles.settings."10-suwayomi-server" = {
      "${cfg.dataDir}/.local/share/Tachidesk".d = {
        mode = "0700";
        inherit (cfg) user group;
      };
    };
```
