From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Tue, 02 Sep 2025 22:17:03 +0000
Message-ID: <423343.c3246964343@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3246964343
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the flake works with my Picoscope 3206B. I needed to add the udev.extraRules line to my configuration.nix and also change the product id to 1012 (which must mean the picoscope 3602B product), and also add myself to the plugdev group. 

```
# extra rules for picoscope 3206B support
  services.udev.extraRules = ''
  SUBSYSTEM=="usb", ATTR{idVendor}=="0ce9", ATTR{idProduct}=="1012", TAG+="uaccess", MODE="0664",
 GROUP="plugdev"
  '';
```

The next step is to try figure out what changes we need in the package files (e.g. default.nix).

Martin
