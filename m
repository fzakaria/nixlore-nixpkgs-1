From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Thu, 12 Dec 2024 19:35:00 +0000
Message-ID: <359126.rc1882772851@nixpkgs.nixlore.dev>
In-Reply-To: <359126.rc1882038786@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev> <359126.rc1882038786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#discussion_r1882772851
X-GitHub-Login: BonusPlay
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

You are correct. I had some trouble configuring both at the same time and UI is probably more common usage. I just want to merge something that's working for now, I can follow up with a PR to add headless as well.
