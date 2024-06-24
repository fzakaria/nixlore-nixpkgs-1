From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary: init at 0.3
Date: Mon, 24 Jun 2024 03:48:15 +0000
Message-ID: <322087.rc1650299406@nixpkgs.nixlore.dev>
In-Reply-To: <322087.patch.07981399fa34@nixpkgs.nixlore.dev>
References: <322087@nixpkgs.nixlore.dev> <322087.patch.07981399fa34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322087#discussion_r1650299406
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  buildInputs = [ libadwaita ];
> +
> +  dependencies = with python3Packages; [ pygobject3 ];
> +
> +  dontWrapGApps = true;
> +  makeWrapperArgs = [ ''''${gappsWrapperArgs[@]}'' ];

double quotes are less tortured
```suggestion
  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
```
