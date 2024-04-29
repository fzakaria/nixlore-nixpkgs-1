From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Mon, 29 Apr 2024 10:47:05 +0000
Message-ID: <306959.rc1582855439@nixpkgs.nixlore.dev>
In-Reply-To: <306959.patch.a6b8550e3f60@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev> <306959.patch.a6b8550e3f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#discussion_r1582855439
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -197,7 +174,6 @@ stdenv.mkDerivation rec {
>      "-Dmanpage=true"
>      "-Drtaudio=enabled"
>      "-Drtmidi=enabled"
> -    "-Dsdl=enabled"
>      # "-Duser_manual=true" # needs sphinx-intl

I thought this comment was interesting, so I decided to look into it.

[`git blame` shows](https://github.com/NixOS/nixpkgs/blame/e1a4c08ae81a1e4c99b7496bd232cc4e47708957/pkgs/applications/audio/zrythm/default.nix#L201) that it's over 3 years old! Since then, `python312Packages.sphinx-intl` has been added to nixpkgs. I don't know how important this is to people, but given that we have this package now I think this _could_ be enabled. Not sure how important this is to people. 

Thoughts?

cc @tshaynik
