From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Sun, 06 Oct 2024 23:47:23 +0000
Message-ID: <342877.c2395655538@nixpkgs.nixlore.dev>
In-Reply-To: <342877@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#issuecomment-2395655538
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the .desktop file and icon weren't included, and all of the in-application icons seem to be missing as well.

I fixed the missing desktop/icon file with this:

```nix
postInstall = ''
  mkdir -p $out/share/icons/hicolor/512x512/apps
  cp ../flatpak/io.github.limo_app.limo.png $out/share/icons/hicolor/512x512/apps

  mkdir -p $out/share/applications
  cp ../flatpak/io.github.limo_app.limo.desktop $out/share/applications
'';
```
