From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: add user and group options
Date: Sat, 31 May 2025 12:29:59 +0000
Message-ID: <412653.rc2117786600@nixpkgs.nixlore.dev>
In-Reply-To: <412653.rc2117773593@nixpkgs.nixlore.dev>
References: <412653@nixpkgs.nixlore.dev> <412653.rc2117773593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412653#discussion_r2117786600
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -117,15 +131,27 @@ in
> [...]
> +      filebrowser = {
> +        inherit (cfg) group;
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    users.groups = lib.mkIf (cfg.group == "filebrowser") {
> +      jellyfin = { };

you can mark this conversation as resolved, I don't see the option to do so
