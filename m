From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skanpage: failing to start on sway
Date: Mon, 22 Apr 2024 10:41:39 +0000
Message-ID: <305959.c2069064269@nixpkgs.nixlore.dev>
In-Reply-To: <305959@nixpkgs.nixlore.dev>
References: <305959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305959#issuecomment-2069064269
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried that. Both packages still fail to start correctly.

kdePackages.skanpage prints log, then doesn't either terminate or launch anything:
```
QQmlApplicationEngine failed to load component
qrc:/qml/MainWindow.qml: module "kvantum" is not installed
^C
```

libsForQt5.skanpage segfaults completely if libsForQt5.kirigami2 is in use, something about gpu drivers and kirigami:
https://gist.github.com/LordGrimmauld/96cc7e14a7dc85619ffa56896116c8ab (gist because too long)

The behaviour of libsForQt5.skanpage documented in the first message persists if used in conjunction with kdePackages.kirigami, but doesn't start properly either. And the fact i'd be mising qt libs doesn't feel right.
