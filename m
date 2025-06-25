From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 25 Jun 2025 16:03:47 +0000
Message-ID: <416148.rc2167087293@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2167087293
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,602 @@
> [...]
> +        "${cfg.dataDir}/config".d = {
> +          user = "pangolin";
> +          group = "fossorial";
> +          mode = "0770";
> +        };
> +        "${cfg.dataDir}/config/letsencrypt".d = {
> +          user = "traefik";
> +          group = "traefik";

```suggestion
          group = "fossorial";
```
For some reason, `acme.json` is generated with `fossorial` as its group.
