From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: fetch git submodules
Date: Sat, 16 Nov 2024 09:33:10 +0000
Message-ID: <356415.c2480493821@nixpkgs.nixlore.dev>
In-Reply-To: <356415@nixpkgs.nixlore.dev>
References: <356415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356415#issuecomment-2480493821
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked all other uses of `fetchCargoVendor`:
```
nix-build --check -A cargo-shuttle.cargoDeps.vendorStaging -A hieroglyphic.cargoDeps.vendorStaging -A popsicle.cargoDeps.vendorStaging -A python312Packages.json-stream-rs-tokenizer.cargoDeps.vendorStaging
```

and their hash didn't change, so it seems like they don't use submodules
