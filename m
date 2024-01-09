From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:44:24 +0000
Message-ID: <277898.rc1446647753@nixpkgs.nixlore.dev>
In-Reply-To: <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446647753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
>    };
> +in {
> +  options = {
> +    services.acpid = options true;
> +    boot.initrd.services.acpid = options false;
> +  };
> +
> +  config = mkMerge [

We shoudl avoid mkMerge on config. For me that often caused hard to debug infinite recusions but I am not sure if that was only on me.
