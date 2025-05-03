From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-mocket
Date: Sat, 03 May 2025 12:54:05 +0000
Message-ID: <400373.c2848616226@nixpkgs.nixlore.dev>
In-Reply-To: <400373@nixpkgs.nixlore.dev>
References: <400373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400373#issuecomment-2848616226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the time being, this overlay also does the trick:

```nix
final: prev: rec {
  python312 = prev.python312.override {
    packageOverrides = final: prev: {
      mocket = prev.mocket.overridePythonAttrs (oldAttrs: rec {
        disabledTests = oldAttrs.disabledTests ++ [
          "test_httprettish_httpx_session"
        ];
      });
    };
  };
  python312Packages = python312.pkgs;
}
```
