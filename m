From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scrutiny: use genJqSecretsReplacementSnippet
Date: Thu, 20 Mar 2025 10:55:17 +0000
Message-ID: <320672.rc2005316675@nixpkgs.nixlore.dev>
In-Reply-To: <320672.patch.eca4c6ea1911@nixpkgs.nixlore.dev>
References: <320672@nixpkgs.nixlore.dev> <320672.patch.eca4c6ea1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320672#discussion_r2005316675
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -191,8 +199,10 @@ in
>          '';
>          serviceConfig = {
>            DynamicUser = true;
> -          ExecStart = "${getExe cfg.package} start --config ${settingsFormat.generate "scrutiny.yaml" cfg.settings}";
> +          ExecStart = "${getExe cfg.package} start --config /etc/scrutiny/config.yaml";

Adding files to some global place, such as /etc/, is bad because a) it makes running multiple instances of a service harder and b) it adds "state".

Here is how `sing-box` does:
- https://github.com/NixOS/nixpkgs/blob/262d03879b9020ea2c3879492e7b5d3ace7addfb/nixos/modules/services/networking/sing-box.nix#L65
- https://github.com/NixOS/nixpkgs/blob/262d03879b9020ea2c3879492e7b5d3ace7addfb/nixos/modules/services/networking/sing-box.nix#L69-L70
