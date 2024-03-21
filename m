From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stremio: add ffmpeg as runtime dependency to PATH
Date: Thu, 21 Mar 2024 02:10:40 +0000
Message-ID: <290070.rc1533154094@nixpkgs.nixlore.dev>
In-Reply-To: <290070.rc1527637124@nixpkgs.nixlore.dev>
References: <290070@nixpkgs.nixlore.dev> <290070.rc1527637124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290070#discussion_r1533154094
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/stremio/default.nix b/pkgs/applications/video/stremio/default.nix
> @@ -30,6 +39,8 @@ stdenv.mkDerivation rec {
>      install -Dm 644 images/stremio_window.png $out/share/pixmaps/smartcode-stremio.png
>      ln -s ${nodejs}/bin/node $out/opt/stremio/node
>      ln -s $server $out/opt/stremio/server.js
> +    wrapProgram $out/bin/stremio \
> +      --prefix PATH ":" ${lib.makeBinPath [ ffmpeg ]}

Thanks for the review! I applied the suggested changes.
