From: "shinnku-nikaidou" <shinnku-nikaidou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.accelerate: failure on darwin
Date: Sat, 28 Jun 2025 12:40:04 +0000
Message-ID: <420372.c3015226938@nixpkgs.nixlore.dev>
In-Reply-To: <420372@nixpkgs.nixlore.dev>
References: <420372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420372#issuecomment-3015226938
X-GitHub-Login: shinnku-nikaidou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add this to overlay to avoid this problem: (final: prev: {
            python313 = prev.python313.override {
              packageOverrides = pyf: pyp: {
                accelerate = pyp.accelerate.overridePythonAttrs (_: {
                  doCheck = false;
                });
              };
            };
          })

https://github.com/user-attachments/assets/6ed37001-4c93-49f4-a1e3-b1cee505a020
