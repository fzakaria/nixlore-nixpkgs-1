From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:14:18 +0000
Message-ID: <398587.rc2347235793@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347235793
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/lib.nix b/nixos/modules/services/networking/firewalld/lib.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "";
> +  };
> +in
> +{
> +  inherit mkPortOption;
> +  inherit protocolOption;
> +
> +  toXmlAttrs = lib.mapAttrs' (name': lib.nameValuePair ("@" + name'));

Nitty question: why "name prime" here?
