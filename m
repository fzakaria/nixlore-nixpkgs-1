From: "BryceBeagle" <BryceBeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Waveforms
Date: Wed, 23 Jul 2025 17:29:38 +0000
Message-ID: <394237.c3109510803@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237#issuecomment-3109510803
X-GitHub-Login: BryceBeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks so much for this PR -- I'm trying to use it locally and encountering this error when using the `adept2-runtime` udev rules. I think the `udev` rule is misconfigured?

```nix
services.udev.packages = [ 
  waveforms-pkgs.adept2-runtime
];
```

```
       > Verifying udev rules using udevadm verify...
       > /nix/store/15g3133c0ns413ff8xc6i22bqvl5pr4n-udev-rules/52-digilent-usb.rules:1 GROUP key takes '=' or ':=' operator, assuming '='.
       > /nix/store/15g3133c0ns413ff8xc6i22bqvl5pr4n-udev-rules/52-digilent-usb.rules:2 GROUP key takes '=' or ':=' operator, assuming '='.
       > /nix/store/15g3133c0ns413ff8xc6i22bqvl5pr4n-udev-rules/52-digilent-usb.rules: udev rules check failed.
```
