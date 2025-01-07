From: "DictXiong" <DictXiong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 10:38:41 +0000
Message-ID: <371075.rc1905256209@nixpkgs.nixlore.dev>
In-Reply-To: <371075.rc1905175612@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.rc1905175612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1905256209
X-GitHub-Login: DictXiong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.md b/nixos/modules/services/networking/doh-server.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +```nix
> +services.doh-server = {
> +  enable = true;
> +  settings = {
> +    listen = [ ":443" ];
> +    upstream = [ "udp:1.1.1.1:53" ];
> +    cert = "/path/to/cert.crt";

Maybe `systemd.services.doh-server` should configure `requires` and `after` instead of `requiredBy` and `before`?
