From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Sat, 29 Mar 2025 14:14:36 +0000
Message-ID: <371458.rc2019809520@nixpkgs.nixlore.dev>
In-Reply-To: <371458.rc1974430105@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.rc1974430105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2019809520
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,134 @@
> [...]
> +    systemd.services.lubelogger = {
> +      description = "LubeLogger";
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        Kestrel__Endpoints__Http__Url = "http://localhost:${toString cfg.port}";

On my system `curl '[::1]:5000'` and `curl 127.0.0.1:5000` both work.
