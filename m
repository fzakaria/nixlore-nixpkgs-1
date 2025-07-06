From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Sun, 06 Jul 2025 16:49:25 +0000
Message-ID: <422943.rc2188466444@nixpkgs.nixlore.dev>
In-Reply-To: <422943.patch.fe16ed6e3bf0@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.patch.fe16ed6e3bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2188466444
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -287,6 +287,43 @@ in
> [...]
> +              description = ''
> +                Restrict logins to a specific server (optional, but recommended).
> +                You can find a Discord server's  by right-clicking the server icon,
> +                and select “Copy Server ID”.
> +              '';
> +            };
> +            serverRoles = lib.mkOption {
> +              type = lib.types.str;

If it's supposed to be comma-separated, you can use `lib.types.commas`
```suggestion
              type = lib.types.commas;
```
which also will be mergeable, if defined in multiple places.
