From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.mediatomb: fix vlc reference
Date: Sun, 15 Sep 2024 12:52:51 +0000
Message-ID: <341865.rc1760041543@nixpkgs.nixlore.dev>
In-Reply-To: <341865.patch.7960660f55ff@nixpkgs.nixlore.dev>
References: <341865@nixpkgs.nixlore.dev> <341865.patch.7960660f55ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341865#discussion_r1760041543
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -52,7 +51,7 @@ let
>            <accept-url>yes</accept-url>
>            <first-resource>yes</first-resource>
>            <accept-ogg-theora>yes</accept-ogg-theora>
> -          <agent command="${libsForQt5.vlc}/bin/vlc"
> +          <agent command="${vlc}/bin/vlc"

We should set `mainProgram` on `vlc` and use
```suggestion
          <agent command="${lib.getExe vlc}"
```
