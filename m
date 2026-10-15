From: "azrdev" <azrdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixos option to allow changing sane backend settings
Date: Thu, 15 Oct 2026 20:45:47 +0000
Message-ID: <295008.c6201919667@nixpkgs.nixlore.dev>
In-Reply-To: <295008@nixpkgs.nixlore.dev>
References: <295008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295008#issuecomment-6201919667
X-GitHub-Login: azrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* this issue is still valid: `environment.etc` cannot override the backend-specific config files in `/etc/sane-config/*.conf`
* the workaround by @michalrus  linked here (and in #17411 and in <https://wiki.nixos.org/wiki/Scanners>) has been removed from that URL (http 404)
* I managed to append to the airscan config file using the following nixos config snippet:

~~~nix
hardware.sane.extraBackends = [
  (pkgs.sane-airscan.overrideAttrs (previousAttrs: {
    postInstall = (previousAttrs.postInstall or "") + ''
      echo -e '[devices]\nBrother MFC-7360N = http://mufu-hostname/WebServices/ScannerService, WSD' >> $out/etc/sane.d/airscan.conf
    '';
  }))
];
~~~
