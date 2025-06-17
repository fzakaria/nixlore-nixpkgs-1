From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 16:40:40 +0000
Message-ID: <414495.c2981067608@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2981067608
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have this in `environment.systemPackages` (inside a `with pkgs;`):

```
    (haskell.lib.compose.overrideSrc {
      src = fetchFromGitHub {
        owner = "bmillwood";
        repo = "elm-compiler";
        rev = "c8ca5e14650a77446a6577eb356ddd09c3928bac";
        sha256 = "sha256-H9+dOILnszejlylsV7Dd7TFuXuKGc/+7kYeNhN4SVXg=";
      };
    } elmPackages.elm)
```

I do not know how to turn this into a nixpkgs PR. I'm hoping someone else more familiar with the elm packaging will be able to pick that up.
