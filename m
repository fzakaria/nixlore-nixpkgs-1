From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Sun, 28 Jul 2024 03:57:17 +0000
Message-ID: <329794.rc1694054939@nixpkgs.nixlore.dev>
In-Reply-To: <329794.rc1693931113@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.rc1693931113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1694054939
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      desktopName = "VATprism";
> +      exec = "vatprism";
> +      terminal = false;
> +      icon = "vatprism";
> +    })
> +  ];
> +
> +  mvnHash = "sha256-9uyNCUqnMgpiwm2kz544pWNB/SkRpASm2Dln0e4yZos=";

Honestly a simple `binfmt` settings works wonders.

https://github.com/JohnRTitor/nix-conf/blob/d7ddbdc3753369d8ec69587ae2de4f5d04ded899/pkgs/settings.nix#L3

Though It will take a lot of time to compile if it is not cached and large enough.

After enabling `binfmt` and rebooting, a simple `--system aarch64-linux` should work with nix commands where you'd like to compile for `aarch64-linux`.
