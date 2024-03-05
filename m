From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.86.2 -> 1.87.0
Date: Tue, 05 Mar 2024 15:57:37 +0000
Message-ID: <292191.c1979098877@nixpkgs.nixlore.dev>
In-Reply-To: <292191@nixpkgs.nixlore.dev>
References: <292191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292191#issuecomment-1979098877
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Кому надоело жадать (как мне :) ) Для новой версии подставить version="..."
```
  nixpkgs.overlays = [ 
      (
        final: prev: { 
          vscode = prev.vscode.overrideAttrs (_: rec { 
            version = "1.87.0";
            plat = "linux-x64";
            archive_fmt = "tar.gz";
            pname = "vscode";
            src = prev.fetchurl {
              url = "https://update.code.visualstudio.com/${version}/${plat}/stable";
              sha256 = "00izdy01d34czxfjn6rv4vg179r7f264bls5fib4caakj9bblalw";
              name = "VSCode_${version}_${plat}.${archive_fmt}";
            };
          });
        }
      )
    ];
```
![изображение](https://github.com/NixOS/nixpkgs/assets/127855981/f8ba4055-4179-46a9-8ae8-df5f8a62fdc4)
