From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Fri, 05 Jan 2024 08:21:32 +0000
Message-ID: <278277.c1878292158@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1878292158
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Keybase did a re-release with the same version number, tripping up the default `fetchFromGitHub` configuration. I don't have the time to do an additional PR right now, but for the existing ones and for anyone else needing a quickfix, this is my overlay:
```nix
  nixpkgs.overlays = [(
    self: super:
    {
      keybase = super.keybase.overrideAttrs ( old: rec {
        pname = "keybase";
        version = "6.2.4";
        src = super.fetchFromGitHub {
          owner = "keybase";
          repo = "client";
          rev = "ae7e4a1c153403106352bd2fcfa7f16d54f35974"; #"v${version}";
          hash = "sha256-z7vpCUK+NU7xU9sNBlQnSy9sjXD7/m8jSRKfJAgyyN8=";
        };
      });

      keybase-gui = super.keybase-gui.overrideAttrs ( old: rec {
        pname = "keybase-gui";
        version = "6.2.4";
        versionSuffix = "20240101011938.ae7e4a1c15";
        src = super.fetchurl {
          url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
          hash = "sha256-XyGb9F83z8+OSjxOaO5k+h2qIY78ofS/ZfTXki54E5Q=";
        };
      });
    }
  )];
```
Specifically the default configuration has `fetchFromGitHub` try https://github.com/keybase/client/archive/v6.2.4.tar.gz which at time of writing yields:
```txt
the given path has multiple possibilities: #<Git::Ref:0x00007fdfcdd38218>, #<Git::Ref:0x00007fdfcdd5c320>
```
