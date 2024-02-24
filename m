From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.mediathekview: init at 1.0.9
Date: Sat, 24 Feb 2024 13:42:49 +0000
Message-ID: <289562.rc1501470741@nixpkgs.nixlore.dev>
In-Reply-To: <289562.patch.2e13364360a9@nixpkgs.nixlore.dev>
References: <289562@nixpkgs.nixlore.dev> <289562.patch.2e13364360a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289562#discussion_r1501470741
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/mediathekview/default.nix b/pkgs/applications/video/kodi/addons/mediathekview/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-XYyocXFTiYO7Ar0TtxjpCAy2Ywtnwb8BTxdKxwDWm4Y=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    myconnpy
> +  ];
> +
> +  passthru.updateScript = addonUpdateScript {

this slipped by me... your other PR reminded me this isn't necessary

see https://github.com/NixOS/nixpkgs/pull/291065 as an example - `fetchFromGitHub` is enough to make the bot update the package

if you don't mind can you please remove this whenever you get a chance - it serves no purpose and can lead people down the wrong path

thank you and sorry for missing! 🙇‍♂️
