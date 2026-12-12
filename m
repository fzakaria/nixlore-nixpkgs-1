From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewalld: Fix zones not allowing for target=default
Date: Sat, 12 Dec 2026 05:24:32 +0000
Message-ID: <600389.rc4897055325@nixpkgs.nixlore.dev>
In-Reply-To: <600389.patch.05b2dffbc043@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev> <600389.patch.05b2dffbc043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389#discussion_r4897055325
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -93,13 +93,13 @@ in
> [...]
>              "ACCEPT"
>              "%%REJECT%%"
>              "DROP"
> -          ];
> -          description = "Action for packets that doesn't match any rules.";
> -          default = "%%REJECT%%";
> +          ]);
> +          description = "Action for packets that doesn't match any rules. If null, ICMP are accepted and all other packets are rejected (default behavior).";

```suggestion
          description = "Action for packets that doesn't match any rules. If null, ICMP packets are accepted and others are rejected.";
```
