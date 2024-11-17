From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Sun, 17 Nov 2024 19:03:03 +0000
Message-ID: <355416.c2481432259@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2481432259
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unit specifier comes from whatever was given to `uwsm start` as the main argument, that is how uwsm in the units knows what to search for and do stuff with. In case of `uwsm start hyprland-uwsm.desktop` the resulting specifier will indeed be `hyprland\x2duwsm.desktop`. No double wrapping will happen, since uwsm is capable of parsing `Exec=uwsm start ...` from such entries. But launching non-uwsm entries by uwsm is preferable. As is launching uwsm entries via DMs.
