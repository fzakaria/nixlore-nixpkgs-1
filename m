From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Tue, 19 Dec 2023 17:36:39 +0000
Message-ID: <273492.rc1431739549@nixpkgs.nixlore.dev>
In-Reply-To: <273492.rc1422250566@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.rc1422250566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1431739549
X-GitHub-Login: SuperSandro2000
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

If you just want the service file, then systemd.packages should be used.
