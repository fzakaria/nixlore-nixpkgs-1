From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 11 Feb 2024 01:53:17 +0000
Message-ID: <287399.c1937390814@nixpkgs.nixlore.dev>
In-Reply-To: <287399@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#issuecomment-1937390814
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the most idiomatic way to test my fork using my NixOS machine (which uses a flake)? Would it be to add my fork as an upstream flake input, or perhaps rebuild and point to my local copy of nixpkgs somehow?

I'm not entirely sure. I've had a bit of trouble testing PRs with modules myself, without ruining my local setup. AFAIK, there are at least these alternatives:

- include the changes to your config locally, and override with package overlays and `disabledModules`.
- (arguably the best option, but takes a bit to set up, especially considering this is a hardware module) create a nixos configuration with the settings you need, and spin it up in a QEMU VM with `nixos-rebuild build-vm`.
- Set up a test machine or a permanent test VM.
- override your local nixpkgs to the unstable fork - be very careful with this, as it might run migrations and do irreversible changes to the state of the system.

Usually, I'd encourage to write a nixos test, but since this is hardware dependent it might be a bit difficult.
