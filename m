From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opnborg: init module
Date: Thu, 31 Oct 2024 21:52:04 +0000
Message-ID: <351630.rc1825209519@nixpkgs.nixlore.dev>
In-Reply-To: <351630.rc1824778787@nixpkgs.nixlore.dev>
References: <351630@nixpkgs.nixlore.dev> <351630.rc1824778787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351630#discussion_r1825209519
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opnborg.nix b/nixos/modules/services/monitoring/opnborg.nix
> @@ -0,0 +1,104 @@
> [...]
> +let
> +  cfg = config.services.opnborg;
> +in
> +{
> +  options.services.opnborg = {
> +    enable = mkEnableOption "opnborg";
> +
> +    user = mkOption {

It's not about having a separate user. I think that makes sense. It's about creating an explicit user versus letting systemd create one implicitly via [DynamicUser](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=).

It's explained in more detail when to use what in https://discourse.nixos.org/t/predefined-uids-gids-when-to-use-them-and-when-not-to-use-them/956/3
