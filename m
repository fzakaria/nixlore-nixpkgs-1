From: "higherorderfunctor" <higherorderfunctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_standardnotes_3.181.23_=E2=86=92_3.191.4?=
Date: Sat, 15 Jun 2024 19:24:52 +0000
Message-ID: <293270.c2170548106@nixpkgs.nixlore.dev>
In-Reply-To: <293270@nixpkgs.nixlore.dev>
References: <293270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293270#issuecomment-2170548106
X-GitHub-Login: higherorderfunctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You now have to allow electron 27 to be used since it went EOL.

I reported it upstream: https://github.com/standardnotes/forum/issues/3626

```nix
      import nixpkgs {
        inherit system;
        overlays = import ./overlays {inherit inputs lib;};
        config = {
          allowUnfree = true;
          permittedInsecurePackages = [
            "electron-27.3.11" # standard notes
          ];
        };
      });
```
