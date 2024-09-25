From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almo: init at 0.9.5-alpha
Date: Wed, 25 Sep 2024 16:12:13 +0000
Message-ID: <343864.c2374526801@nixpkgs.nixlore.dev>
In-Reply-To: <343864@nixpkgs.nixlore.dev>
References: <343864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343864#issuecomment-2374526801
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes almo on linux:

```nix
  # remove darwin-only linker flag on linux
  postPatch = lib.optionalString (!stdenv.isDarwin) ''
    substituteInPlace scripts/pybind.sh \
      --replace-fail " -undefined dynamic_lookup" ""
  '';
```
