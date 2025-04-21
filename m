From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Mon, 21 Apr 2025 17:19:22 +0000
Message-ID: <308028.c2819059437@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2819059437
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied this overlay:
```nix
final: prev: {
  linuxPackages_latest = prev.linuxPackages_latest.extend (lpfinal: lpprev: {
    xone = lpprev.xone.overrideAttrs (oldAttrs: {
      version = "0.3-unstable-2025-04-18";
      src = prev.fetchFromGitHub {
        owner = "dlundqvist";
        repo = "xone";
        rev = "c682b0cd4fd56d2d9639b64787034a375535eb4b";
        sha256 = "sha256-QGmrOCiMa/Nrm2ln7aO+QVL3F5nAK2n6qWMVn+VMwcM=";
      };
      patches = [ ];
    });
  });
}
```
Dongle pairing button still won't work for me. Probably something is missing on nix side.
```
Apr 21 19:13:51 milaptop kernel: xone-dongle 1-3:1.0: Direct firmware load for xow_dongle_045e_02e6.bin failed with error -2
Apr 21 19:13:51 milaptop kernel: xone-dongle 1-3:1.0: xone_mt76_init_address: MAC address 62:45:b4:e7:a4:ef looks suspicious. Counterfeit adapter? That may be fine, but consider passing override_mac= to deconflict with others nearby
```
