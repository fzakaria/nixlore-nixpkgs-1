From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: the ping frequency can now also be configured for the server
Date: Tue, 03 Sep 2024 13:55:40 +0000
Message-ID: <339232.rc1742111046@nixpkgs.nixlore.dev>
In-Reply-To: <339232.rc1742087430@nixpkgs.nixlore.dev>
References: <339232@nixpkgs.nixlore.dev> <339232.rc1742087430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339232#discussion_r1742111046
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -232,13 +239,6 @@ let
>            default = true;
>          };
>  
> -        # The original argument name `websocketPingFrequency` is a misnomer, as the frequency is the inverse of the interval.
> -        websocketPingInterval = lib.mkOption {

It's not needed, the option for the client doesn't change, we merge `commonOptions` into the options for both client and server, so moving the option there just makes it available for the server as well as for the client.
