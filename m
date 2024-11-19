From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Tue, 19 Nov 2024 07:24:08 +0000
Message-ID: <354543.rc1847767109@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1847767109
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/convert-license.nix b/pkgs/data/fonts/nerd-fonts/convert-license.nix
> @@ -0,0 +1,17 @@
> [...]
> +  "LicenseRef-UbuntuFont" = ufl;
> +  "LicenseRef-VicFieger" = free; # upstream `src/unpatched-fonts/HeavyData/Vic Fieger License.txt`
> +  "MIT OR OFL-1.1-no-RFN" = mit;
> +  "OFL-1.1-RFN" = ofl;
> +  "OFL-1.1-no-RFN or LGPL-2.1-only" = ofl;
> +  "OFL-1.1-no-RFN" = ofl;
> +}
> +.${licenseString} or licenseString # Others simply use single SPDX license IDs.

And here use `getAttr` or something alike. Plus, I'm not sure I like that `or licenseString`, I think an evaluation failure should be thrown when a license existing in upstream's list is not mapped to something in this table.
