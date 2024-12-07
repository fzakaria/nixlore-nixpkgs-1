From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Sat, 07 Dec 2024 11:06:26 +0000
Message-ID: <339533.rc1874398203@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1842564762@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1842564762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1874398203
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cato-client.nix b/nixos/modules/services/networking/cato-client.nix
> @@ -0,0 +1,48 @@
> [...]
> +      enable = true;
> +      description = "Cato Networks Linux client - connects tunnel to Cato cloud";
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        #User = "cato-client";
> +        User = "root";

I've done what I can for now, but I'd really appreciate some guidance on securing this thing more. It still has basically full read and write access to home and system.
