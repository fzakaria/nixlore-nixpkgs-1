From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mptcpd: generate config declaratively
Date: Mon, 06 Jul 2026 19:24:25 +0000
Message-ID: <395893.rc3531521581@nixpkgs.nixlore.dev>
In-Reply-To: <395893.patch.8f80c31bc35b@nixpkgs.nixlore.dev>
References: <395893@nixpkgs.nixlore.dev> <395893.patch.8f80c31bc35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395893#discussion_r3531521581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcpd.nix b/nixos/modules/services/networking/mptcpd.nix
> @@ -7,6 +7,17 @@
>  let
>  
>    cfg = config.services.mptcpd;
> +  settingsFormat = pkgs.formats.ini { };
> +
> +  configFile = settingsFormat.generate "mptcpd.conf" (
> +    lib.recursiveUpdate {

See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md on how to properly set default values.
