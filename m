From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Sun, 15 Dec 2024 19:39:03 +0000
Message-ID: <359126.rc1885826795@nixpkgs.nixlore.dev>
In-Reply-To: <359126.rc1882038786@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev> <359126.rc1882038786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#discussion_r1885826795
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    inherit desktopItem;
> +    inherit meta;
> +  };
> +in
> +buildFHSEnv {
> +  name = "bindiff";
> +  targetPkgs = pkgs: [ pkg ];
> +  runScript = "${pkg}/opt/bindiff/bin/bindiff -ui";

I suggest you leave `-ui` out and start with that. You can then still find a way to create a wrapper or whatever to add it.
