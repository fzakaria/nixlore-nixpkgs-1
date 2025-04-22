From: "evilwombat" <evilwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Tue, 22 Apr 2025 00:53:42 +0000
Message-ID: <308028.c2819793026@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2819793026
X-GitHub-Login: evilwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to rerun the firmware download script, which will pull in the
firmware file for your specific model of dongle. Driver isn't finding this
file and is falling back to the default firmware. That is why the pairing
button isn't working.

On Mon, Apr 21, 2025, 1:19 PM Artem Timofeev ***@***.***>
wrote:

> Applied this overlay:
>
> final: prev: {
>   linuxPackages_latest = prev.linuxPackages_latest.extend (lpfinal: lpprev: {
>     xone = lpprev.xone.overrideAttrs (oldAttrs: {
>       version = "0.3-unstable-2025-04-18";
>       src = prev.fetchFromGitHub {
>         owner = "dlundqvist";
>         repo = "xone";
>         rev = "c682b0cd4fd56d2d9639b64787034a375535eb4b";
>         sha256 = "sha256-QGmrOCiMa/Nrm2ln7aO+QVL3F5nAK2n6qWMVn+VMwcM=";
>       };
>       patches = [ ];
>     });
>   });}
>
> Dongle pairing button still won't work for me. Probably something is
> missing on nix side.
>
> Apr 21 19:13:51 milaptop kernel: xone-dongle 1-3:1.0: Direct firmware load for xow_dongle_045e_02e6.bin failed with error -2
> Apr 21 19:13:51 milaptop kernel: xone-dongle 1-3:1.0: xone_mt76_init_address: MAC address 62:45:b4:e7:a4:ef looks suspicious. Counterfeit adapter? That may be fine, but consider passing override_mac= to deconflict with others nearby
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2819059437>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AARUYE4TPFTNEOIQW2HTY6322USC7AVCNFSM6AAAAAB3FKLBJCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQMJZGA2TSNBTG4>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
> *atimofeev* left a comment (NixOS/nixpkgs#308028)
> <https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2819059437>
>
> Applied this overlay:
>
> final: prev: {
>   linuxPackages_latest = prev.linuxPackages_latest.extend (lpfinal: lpprev: {
>     xone = lpprev.xone.overrideAttrs (oldAttrs: {
>       version = "0.3-unstable-2025-04-18";
>       src = prev.fetchFromGitHub {
>         owner = "dlundqvist";
>         repo = "xone";
>         rev = "c682b0cd4fd56d2d9639b64787034a375535eb4b";
>         sha256 = "sha256-QGmrOCiMa/Nrm2ln7aO+QVL3F5nAK2n6qWMVn+VMwcM=";
>       };
>       patches = [ ];
>     });
>   });}
>
> Dongle pairing button still won't work for me. Probably something is
> missing on nix side.
>
> Apr 21 19:13:51 milaptop kernel: xone-dongle 1-3:1.0: Direct firmware load for xow_dongle_045e_02e6.bin failed with error -2
> Apr 21 19:13:51 milaptop kernel: xone-dongle 1-3:1.0: xone_mt76_init_address: MAC address 62:45:b4:e7:a4:ef looks suspicious. Counterfeit adapter? That may be fine, but consider passing override_mac= to deconflict with others nearby
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2819059437>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AARUYE4TPFTNEOIQW2HTY6322USC7AVCNFSM6AAAAAB3FKLBJCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQMJZGA2TSNBTG4>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
