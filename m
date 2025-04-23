From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: should not try to autoupdate
Date: Wed, 23 Apr 2025 13:23:31 +0000
Message-ID: <401086.c2824294312@nixpkgs.nixlore.dev>
In-Reply-To: <401086@nixpkgs.nixlore.dev>
References: <401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401086#issuecomment-2824294312
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried patching it.
and noticed that the other postExtract patch is also not applied, .desktop file gets created etc.

I think the postExtract attribute is filter out here https://github.com/NixOS/nixpkgs/blob/cfc9542f42a96874c3303cae0b5832b6b1e2c8bc/pkgs/build-support/appimage/default.nix#L91

```nix
  postExtract = ''
    # disable creating a desktop file and icon in the home folder during runtime
    linuxConfigFilename=$out/resources/app/build/main/linux-*.mjs
    echo "export function registerLinuxConfig() {}" > $linuxConfigFilename

    # disable auto-updates
    substituteInPlace $out/resources/app/build/main/main-entry-*.mjs --replace-fail \
      "userConf.auto_update_disabled" "true"

```
