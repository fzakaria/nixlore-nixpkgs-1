From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stremio: add ffmpeg as runtime dependency to PATH
Date: Sun, 17 Mar 2024 23:07:35 +0000
Message-ID: <290070.rc1527637124@nixpkgs.nixlore.dev>
In-Reply-To: <290070.patch.b6c9a617ba69@nixpkgs.nixlore.dev>
References: <290070@nixpkgs.nixlore.dev> <290070.patch.b6c9a617ba69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290070#discussion_r1527637124
X-GitHub-Login: SuperSandro2000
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

```suggestion
      --suffix PATH ":" ${lib.makeBinPath [ ffmpeg ]}
```
we should probably fall back to that if there is no other ffmpeg in PATH
