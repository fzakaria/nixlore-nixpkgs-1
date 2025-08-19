From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Tue, 19 Aug 2025 11:26:19 +0000
Message-ID: <425219.rc2284949510@nixpkgs.nixlore.dev>
In-Reply-To: <425219.rc2281487788@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.rc2281487788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2284949510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -126,58 +153,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      pyqt6
> +      pyqt6-sip
> +      pyqt6-webengine
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      AVKit
> +      CoreAudio
> +    ];

Ok, so I would drop the
```nix
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      AVKit
      CoreAudio
    ];
```
completely.
Then, you may also add
```nix
  badPlatforms = [
    # pyqt6-webengine is broken on darwin
    # https://github.com/NixOS/nixpkgs/issues/375059
    lib.systems.inspect.patterns.isDarwin
  ];
```
to `meta`.
