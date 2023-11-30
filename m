From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 05:33:20 +0000
Message-ID: <269356.rc1410174142@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1409136391@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1409136391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1410174142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -56,16 +56,17 @@ let
> [...]
> -  gnome38Extensions = mapUuidNames (produceExtensionsList "38");
> -  gnome40Extensions = mapUuidNames (produceExtensionsList "40");
> -  gnome41Extensions = mapUuidNames (produceExtensionsList "41");
> -  gnome42Extensions = mapUuidNames (produceExtensionsList "42");
> -  gnome43Extensions = mapUuidNames (produceExtensionsList "43");
> -  gnome44Extensions = mapUuidNames (produceExtensionsList "44");
> -  gnome45Extensions = mapUuidNames (produceExtensionsList "45");
> +  gnome38Extensions = mapUuidNames (produceExtensionsList "38") // { recurseForRelease = false; };

How about 1d5a3536372ef2eec1725adf275d66f12a282f2d?
