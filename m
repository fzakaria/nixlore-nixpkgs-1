From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable log upload by default
Date: Fri, 27 Oct 2023 07:49:27 +0000
Message-ID: <263717.rc1374197883@nixpkgs.nixlore.dev>
In-Reply-To: <263717.rc1374150065@nixpkgs.nixlore.dev>
References: <263717@nixpkgs.nixlore.dev> <263717.rc1374150065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263717#discussion_r1374197883
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -29,6 +29,18 @@ in {
>        description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
>      };
>  
> +    enableLogUpload = mkOption {

I would not name it as something that discourages users to toggle it out of fear.
Practically speaking, Tailscale will not refuse support, they will just ask you to turn on logging before they can help you further. To have a look into your logs, they will ask you for your machine identifier, which you generate using `tailscale bugreport`. If you have logs turned off, the command outputs `BUG-NO-LOGS-NO-SUPPORT-this-node-has-had-its-logging-disabled` so its relatively clear whats going on, you cannot really miss it.
