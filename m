From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anyconnect
Date: Mon, 12 Jan 2026 04:26:19 +0000
Message-ID: <306647.c3736838433@nixpkgs.nixlore.dev>
In-Reply-To: <306647@nixpkgs.nixlore.dev>
References: <306647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306647#issuecomment-3736838433
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xeyk Funny you mention this now, I just succeeded to connect for the first time last Friday. And it wasn't with secure client...

I continued my attempt to package it for a while, got to a decent point where both `vpnagentd` and `vpnui` are running great, but I am hitting an error when trying to connect, there is no error logged anywhere and I am guessing there is still a dependency missing (or incompatible). But eventually gave up and got back trying other ways. 

While debugging and comparing NixOS and Arch, I fixed two "issues" in my server configuration and I noticed that I was now able to connect with networkmanager on Arch... but not on NixOS with the same config (server returns 401). Turns out this was [a bug on `openconnect` that was fixed](https://gitlab.com/openconnect/openconnect/-/issues/659) over a year ago, still officially unreleased but packaged on Arch. The fix hasn't made its way to nixpkgs-unstable just yet. 

So here are your options:

1. Use networkmanager: Add an overlay to your config to use the latest commit of `openconnect`. This worked for me for Meraki/MX!
2. Use `openconnect-sso`: Upstream is broken but I ironed out a couple of compatibility bugs in a fork, but still getting the 401, even with the patched `openconnect` package. I might continue this work to have a backup plan in case a future MX version update breaks compatibility with nm.
3. Use IPSec: If you can manage the server, that can be enabled on Meraki and you could use that instead of Anyconnect protocol (no SAML though?).
4. Secure client: Theoretically, I guess running from distrobox should work since it's able to share dbus. I am able to get to the same crash as when I try to package it in Nix, but it took me a fraction of the time to get there. Given the other options, I am not quite sure secure client on either distrobox or Nix package is a good idea anymore.

If that could help, here's an [`openconnect` derivation](https://github.com/JeffDess/openconnect-sso/blob/master/nix/openconnect.nix) that you could use as an overlay.
