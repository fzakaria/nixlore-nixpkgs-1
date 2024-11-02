From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Sat, 02 Nov 2024 16:22:01 +0000
Message-ID: <352621.c2453038327@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2453038327
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.yabai.package =
      (import
        (builtins.fetchTarball {
          url = "https://github.com/NixOS/nixpkgs/archive/03bffabd6b96e7b260e1136af03b95e2dcb1ea72.tar.gz";
          sha256 = "1impvdbk94x91wspp8cf4q7rj090ffslclxvlmggkf6ai79jihva";
        })
        {
          system = "aarch64-darwin";
        }
      ).yabai;

```
and `darwin-rebuild switch`, my `yabairc` has this:
```
sudo yabai --load-sa
```
then:
```
$ file /Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader
/Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
```
This is expected, an arm64 executable, the SA does not work.
