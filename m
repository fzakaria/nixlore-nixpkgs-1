From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 17:31:18 +0000
Message-ID: <296835.rc1534347235@nixpkgs.nixlore.dev>
In-Reply-To: <296835.rc1533435539@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev> <296835.rc1533435539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1534347235
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
> @@ -33,6 +34,9 @@ let
>      ] ++ lib.optionals mpv.vapoursynthSupport [
>        mpv.vapoursynth.python3
>      ]);
> +
> +    availableFontPaths = map (x: "${x}/share/fonts") (builtins.filter (n: builtins.pathExists "${n}/share/fonts") scripts);

Actually, I felt like this isn't actually needed. Only OSCs needs those custom fonts and I don't think anyone would use multiple OSCs in one time. And at least [nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+FONTCONFIG+path%3Apkgs%2Fapplications%2Fvideo%2Fmpv&type=code) don't have other scripts (that isn't a OSC) need custom fonts
