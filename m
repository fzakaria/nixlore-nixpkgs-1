From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kasmvnc: init at 1.3.3
Date: Wed, 11 Dec 2024 00:55:36 +0000
Message-ID: <363943.rc1879154682@nixpkgs.nixlore.dev>
In-Reply-To: <363943.patch.3dbca606e7eb@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev> <363943.patch.3dbca606e7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943#discussion_r1879154682
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kasmvnc.nix b/nixos/modules/services/networking/kasmvnc.nix
> @@ -0,0 +1,641 @@
> [...]
> +
> +in
> +{
> +  options = {
> +    services.kasmvnc = {
> +      enable = lib.mkEnableOption "KasmVNC service";
> +
> +      desktop = {

This looks like a PITA to write and maintain and I don't see a benefit in replicating every upstream option; it's a fool's errand.

Please just make this an [RFC42-style settings option](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).

What you could optionally also do is provide some abstract options that set the relevant settings internally if that makes sense to do in some regard.
