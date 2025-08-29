From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Fri, 29 Aug 2025 18:42:04 +0000
Message-ID: <419487.rc2310856122@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2310856122
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,47 @@
> [...]
> +    };
> +    security.polkit.enable = true;
> +    systemd.tmpfiles.rules = [
> +      "d ${targetBaseDir} 0755 ${timekprUser} ${timekprGroup} -"
> +      "d ${targetBaseDir}/config 0755 ${timekprUser} ${timekprGroup} -"
> +      "d ${targetBaseDir}/work 0755 ${timekprUser} ${timekprGroup} -"
> +    ];
> +  };

It'd be great to see a maintainer for this new module:

```suggestion
  };

  meta.maintainers = [ lib.maintainers.atry ];
```
