From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: GNOME Settings Power Mode doesn't do anything?
Date: Thu, 02 Nov 2023 21:17:25 +0000
Message-ID: <263008.c1791549657@nixpkgs.nixlore.dev>
In-Reply-To: <263008@nixpkgs.nixlore.dev>
References: <263008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263008#issuecomment-1791549657
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observing with `watch -n1 -d powerprofilesctl`, the GUI only gets "stuck" after manually running `sudo cpupower frequency-set -g performance`. And it can be "un-stuck" with `sudo cpupower frequency-set -g powersave`.

Since NixOS hasn't ever emitted `powerManagement.cpuFreqGovernor = lib.mkDefault "performance"` in hardware-configuration.nix, this can be closed.
