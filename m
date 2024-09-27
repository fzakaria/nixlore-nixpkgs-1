From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixlet: init at 0.33.5
Date: Fri, 27 Sep 2024 09:04:37 +0000
Message-ID: <344798.rc1778289071@nixpkgs.nixlore.dev>
In-Reply-To: <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
References: <344798@nixpkgs.nixlore.dev> <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344798#discussion_r1778289071
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixlet/package.nix b/pkgs/by-name/pi/pixlet/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    '';
> +  };
> +in
> +buildGoModule rec {
> +  inherit pname version src;
> +
> +  # check will be unable to access network in sandbox
> +  doCheck = false;

Could we just disable neccessary test? This is OK only if all test depends on network.
