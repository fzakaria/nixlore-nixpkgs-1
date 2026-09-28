From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Mon, 28 Sep 2026 13:42:29 +0000
Message-ID: <423931.rc4122837703@nixpkgs.nixlore.dev>
In-Reply-To: <423931.rc4122406251@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.rc4122406251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r4122837703
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,23 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    security.wrappers.espanso = lib.mkIf (cfg.package.waylandSupport or false) {
> +      capabilities = "cap_dac_override+p";

I'm fairly confused by a few of the above comments; perhaps this should be opened as a new issue if there is a new problem?
