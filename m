From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Thu, 14 Aug 2025 00:02:20 +0000
Message-ID: <403310.rc2274900184@nixpkgs.nixlore.dev>
In-Reply-To: <403310.patch.c156fc5dbe81@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.patch.c156fc5dbe81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2274900184
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +        type = types.path;
> +        default = "${cfg.dataDir}/Incoming";
> +        defaultText = literalExpression "\${config.services.amule.dataDir}/Incoming";
>          description = ''
> -          The user the AMule daemon should run as.
> +          Directory where aMule moves completed downloads.
> +          Files in this directory are automatically shared.
> +          Ensure the aMule service has write permissions

```suggestion
```
The module is already making sure of this, so no need to bother the user.
