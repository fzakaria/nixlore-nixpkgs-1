From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_17: init at 17.2.1; teleport: Use fetchCargoVendor
Date: Mon, 10 Feb 2025 14:12:16 +0000
Message-ID: <380613.rc1949132635@nixpkgs.nixlore.dev>
In-Reply-To: <380613.rc1949129434@nixpkgs.nixlore.dev>
References: <380613@nixpkgs.nixlore.dev> <380613.rc1949129434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380613#discussion_r1949132635
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -165,6 +169,8 @@ let
>        cp -R webassets/. $out
>      '';
>    };
> +
> +  buildGoModule = if (lib.versionAtLeast version "17") then buildGo123Module else buildGo122Module;

Thank you for the hint. I was a bit desperate which is why I came up with my idea, but I will surely look into this!
