From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 87.0 -> 91.0
Date: Thu, 03 Apr 2025 11:10:34 +0000
Message-ID: <395529.c2775409116@nixpkgs.nixlore.dev>
In-Reply-To: <395529@nixpkgs.nixlore.dev>
References: <395529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395529#issuecomment-2775409116
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libiconv doesn't seem to be used anywhere so it can be removed
qtbase, qtmultimedia ,qtwayland,wrapQtAppsHook can be taken from qt6 like qt6.qtbase
--disable-static-qt can be removed since it says unrecognized option
nix-update-script can be added: passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
the package moved to pkgs/by-name
meta = with lib; becomes meta = and the subcomponents get lib. such as lib.licenses since not all subcomponents have lib.
and such small improvements to the package
