From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extraPolicies` doesn't work on firefox-devedition-bin
Date: Sun, 13 Apr 2025 06:48:59 +0000
Message-ID: <265779.c2799811658@nixpkgs.nixlore.dev>
In-Reply-To: <265779@nixpkgs.nixlore.dev>
References: <265779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265779#issuecomment-2799811658
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `firefox-bin` and `firefox-devedition-bin` set `libName` to `"firefox-bin-${version}"`:
https://github.com/NixOS/nixpkgs/blob/10189aca67b6595de22c3b48f4fba3517694a353/pkgs/applications/networking/browsers/firefox-bin/default.nix#L111

So, if `extraPolicies` works for `firefox-bin` but not `firefox-devedition-bin`, setting `libName` to `firefox` would be a wrong direction, though I'm not sure what is the right way.

By the way, `firefox-devedition-bin` is defined here: https://github.com/NixOS/nixpkgs/blob/10189aca67b6595de22c3b48f4fba3517694a353/pkgs/top-level/all-packages.nix#L14449-L14458
