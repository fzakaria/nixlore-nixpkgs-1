From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: make torch tests optional, enabled by default
Date: Tue, 18 Feb 2025 22:20:27 +0000
Message-ID: <383173.c2667051756@nixpkgs.nixlore.dev>
In-Reply-To: <383173@nixpkgs.nixlore.dev>
References: <383173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383173#issuecomment-2667051756
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add
```nix
  passthru = {
    tests = {
      withTorchTests = blosc2.override { runTorchTests = true; };
    };
  };
```
