From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 20:19:38 +0000
Message-ID: <368631.rc1899772590@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899769341@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899769341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899772590
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -121,5 +126,26 @@ let
>            --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
>      '';
>    };
> +
> +  meta = with lib; {

```
meta = {
    description = "Open source, cross-platform Spotify client compatible across multiple platforms";
    longDescription = ''
      Spotube is an open source, cross-platform Spotify client compatible across
      multiple platforms utilizing Spotify's data API and YouTube (or Piped.video or JioSaavn)
      as an audio source, eliminating the need for Spotify Premium
    '';
    downloadPage = "https://github.com/KRTirtho/spotube/releases";
    homepage = "https://spotube.krtirtho.dev/";
    license = lib.licenses.bsdOriginal;
    mainProgram = "spotube";
    maintainers = with lib.maintainers; [ tomasajt ];
    platforms = [
      "x86_64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
      "aarch64-linux"
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```

okay?
