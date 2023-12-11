From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 10:40:10 +0000
Message-ID: <273492.rc1422278834@nixpkgs.nixlore.dev>
In-Reply-To: <273492.rc1422250566@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.rc1422250566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1422278834
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgproxy.nix b/nixos/modules/services/networking/cgproxy.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc."cgproxy/config.json".source = settingsFile;
> +
> +    systemd.packages = [ cfg.package ];

> Why do we need this?

Here in the package contains a service unit file from upstream, that provides autostart while the network is online.
