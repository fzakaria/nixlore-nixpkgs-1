From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anyconnect
Date: Tue, 13 Jan 2026 03:39:49 +0000
Message-ID: <306647.c3741711676@nixpkgs.nixlore.dev>
In-Reply-To: <306647@nixpkgs.nixlore.dev>
References: <306647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306647#issuecomment-3741711676
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xeyk There is no "installable" for that. Since `nixpkgs.networkmanager-openconnect` depends on `nixpkgs.openconnect`, you'd normally have to repackage both to use a custom openconnect version.

This is why overlays are the better solution: An overlay lets you override the `openconnect` package with a patched version. It effectively replaces openconnect system-wide. So whenever a package references `pkgs.openconnect`, it automatically gets your custom version instead. With that approach, `networkmanager-openconnect` doesn't need any modification, it just picks up your custom `openconnect`.

As for the implementation, just [include that](https://gist.github.com/JeffDess/5523300a4bbb30fba7c295e6388fc67a) in your `configuration.nix`, rebuild and you should be good to go. Configure a VPN connection to networkmanager and start it from GUI or CLI (e.g. `nmcli c up "MyVPN"`)

As for my `openconnect-sso` fork, you'd have to run it from the flake like `nix run github:JeffDess/openconnect-sso -- -s https://myserver.com`. But if you have the TLS 1.3/STRAP issue too, won't work yet.
