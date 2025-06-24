From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix python3.13 build
Date: Tue, 24 Jun 2025 02:25:33 +0000
Message-ID: <418653.rc2162838148@nixpkgs.nixlore.dev>
In-Reply-To: <418653.patch.06d80984c41e@nixpkgs.nixlore.dev>
References: <418653@nixpkgs.nixlore.dev> <418653.patch.06d80984c41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418653#discussion_r2162838148
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -118,7 +118,8 @@ python3.pkgs.buildPythonApplication {
>      ++ lib.optionals withMusicBrainzNgs [ musicbrainzngs ]
>      ++ lib.optionals withPahoMqtt [ paho-mqtt ]
>      ++ lib.optionals withPypresence [ pypresence ]
> -    ++ lib.optionals withSoco [ soco ];
> +    ++ lib.optionals withSoco [ soco ]
> +    ++ lib.optionals (pythonAtLeast "3.13") [ standard-telnetlib ];

TIL
