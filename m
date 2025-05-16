From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 08:07:22 +0000
Message-ID: <406725.rc2092553957@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2092553957
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,90 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    users.groups."${nordvpn}" = { };
> +
> +    users.users."${nordvpn}" = {
> +      isNormalUser = true;
> +      group = nordvpn;
> +      home = "/home/${nordvpn}";

Why is this not a system user?
And is the nordvpn variable used when it's just "nordvpn"?
The home directory probably also shouldn't be at /home
