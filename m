From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Mon, 29 Apr 2024 10:59:06 +0000
Message-ID: <306959.rc1582867552@nixpkgs.nixlore.dev>
In-Reply-To: <306959.rc1582855439@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev> <306959.rc1582855439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#discussion_r1582867552
X-GitHub-Login: alex-tee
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

I don't know what the nix packager way to do is, but, for reference, the python requirements to build the user manual are in `requirements.txt`. This is how you can build the user manual in HTML format in English:
```
python3 -m venv venv
source ./venv/bin/activate
# Note: sphinx and friends need to be in the PATH before configuring meson so that user manual-related ninja targets are created
python3 -m pip install -r requirements.txt
# setup meson (meson setup builddir ...)
ninja -C builddir html-manual-en
```

Then the built manual will be available in the builddir under doc/user.
