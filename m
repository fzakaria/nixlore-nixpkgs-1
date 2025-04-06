From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Sun, 06 Apr 2025 18:24:30 +0000
Message-ID: <394995.rc2030224012@nixpkgs.nixlore.dev>
In-Reply-To: <394995.rc2027786411@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.rc2027786411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2030224012
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,140 @@
> [...]
> +              node_id = config.networking.hostName;
> +            };
> +          }
> +        '';
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            listener.tcp = {

Actually, it uses an attrset with the "type" tag field, see my updated implementation.
