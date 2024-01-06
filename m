From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Sat, 06 Jan 2024 03:26:08 +0000
Message-ID: <277647.rc1443601242@nixpkgs.nixlore.dev>
In-Reply-To: <277647.rc1442886127@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.rc1442886127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1443601242
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -34,38 +40,49 @@ let
> [...]
> +    requests
>      w3lib
> -    ipython
> +    yt-dlp
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath [ curl wget ripgrep nodejs readability-extractor postlight-parser ]}"

It's used through dependencies and needs USE_NODE, but you're right it doesn't need to be in the path.
