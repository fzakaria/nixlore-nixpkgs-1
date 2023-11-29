From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Wed, 29 Nov 2023 23:34:55 +0000
Message-ID: <270410.rc1409990851@nixpkgs.nixlore.dev>
In-Reply-To: <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1409990851
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidtui/package.nix b/pkgs/by-name/in/invidtui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  doCheck = true;
> +
> +  postPatch = ''
> +        substituteInPlace cmd/flags.go \
> +          --replace "\"ffmpeg\"" "\"${ffmpeg}/bin/ffmpeg\"" \
> +          --replace "\"mpv\"" "\"${mpv}/bin/mpv\"" \
> +          --replace "\"yt-dlp\"" "\"${yt-dlp}/bin/yt-dlp\""

```suggestion
          --replace "\"ffmpeg\"" "\"${lib.getBin ffmpeg}/bin/ffmpeg\"" \
          --replace "\"mpv\"" "\"${lib.getBin mpv}/bin/mpv\"" \
          --replace "\"yt-dlp\"" "\"${lib.getBin yt-dlp}/bin/yt-dlp\""
```
