From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Thu, 14 Nov 2024 17:16:11 +0000
Message-ID: <339533.rc1842615816@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1842564762@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1842564762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1842615816
X-GitHub-Login: FliegendeWurst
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

For example: https://github.com/NixOS/nixpkgs/blob/8d3ac9beb32a874f1be68113e60641c5adb999d6/nixos/modules/services/misc/zoneminder.nix#L352-L359

I'm mostly a module user, so I can't say which one has the highest-quality implementation.

https://www.ctrl.blog/entry/systemd-service-hardening.html is also a good introduction.
