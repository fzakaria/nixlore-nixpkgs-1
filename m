From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Request] (optional?) patch to disable grabbing file associations in Wine
Date: Sat, 21 Jun 2025 01:17:50 +0000
Message-ID: <417972.c2993223546@nixpkgs.nixlore.dev>
In-Reply-To: <417972@nixpkgs.nixlore.dev>
References: <417972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417972#issuecomment-2993223546
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do think this would be a nice option to have, there are already a few options to do this
Patching Wine:
```nix
wine.overrideAttrs (o: {
      prePatch = ''
        ${o.prepatch or ""}
        echo "Disabling wine menubuilder"
        substituteInPlace "loader/wine.inf.in" --replace-warn \
          'HKLM,%CurrentVersion%\RunServices,"winemenubuilder",2,"%11%\winemenubuilder.exe -a -r"' \
          'HKLM,%CurrentVersion%\RunServices,"winemenubuilder",2,"%11%\winemenubuilder.exe -r"'
      '';
```
There's also an environment variable you can set to disable it `WINEDLLOVERRIDES=winemenubuilder.exe=d`
