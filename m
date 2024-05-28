From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polychromatic: 0.8.0 -> 0.9.1
Date: Tue, 28 May 2024 22:49:17 +0000
Message-ID: <306509.r2083966384@nixpkgs.nixlore.dev>
In-Reply-To: <306509@nixpkgs.nixlore.dev>
References: <306509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306509#pullrequestreview-2083966384
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍🏻 Built and ran it locally but don't have a device to test.

FIY (found while clicking around):

> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""

We could consider doing something like [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/linien-gui/package.nix#L23) and [this](https://github.com/NixOS/nixpkgs/blob/bd1033c356f3eb62391f3ef0b81b0a2811570061/pkgs/applications/science/math/mathematica/generic.nix#L136) to use wayland and fallback to x if not available.

> sh: line 1: killall: command not found
You might need to add `psmisc` as runtimeDependency and/or patch the path [here](https://github.com/polychromatic/polychromatic/blob/111f417a3818076b505de97712c96529751073a0/polychromatic/backends/openrazer.py#L1596)

> Cant find "/usr/share/openrazer/razer.conf.example"
Lastly the daemon is searching in a XDG-folder not available on nix for the default config

But all except the first not blocking a merge from my pov ✌🏻

Reviewed-by: SebTM <SebTM@users.noreply.github.com>
