From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Sat, 26 Oct 2024 11:29:39 +0000
Message-ID: <350085.rc1817833673@nixpkgs.nixlore.dev>
In-Reply-To: <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817833673
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -351,14 +363,6 @@ in
> [...]
> -        StateDirectory = [
> -          "transmission"
> -          "transmission/${settingsDir}"
> -          "transmission/${incompleteDir}"
> -          "transmission/${downloadsDir}"
> -          "transmission/${watchDir}"
> -        ];
> -        StateDirectoryMode = mkDefault 750;

Please do not remove `StateDirectoryMode` nor `StateDirectory`, otherwise they will not be bound in the `RootDirectory`.
