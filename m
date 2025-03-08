From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs-flake: pass full flake to registry if possible
Date: Sat, 08 Mar 2025 01:58:35 +0000
Message-ID: <388090.r2668764165@nixpkgs.nixlore.dev>
In-Reply-To: <388090@nixpkgs.nixlore.dev>
References: <388090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388090#pullrequestreview-2668764165
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is probably an improvement in certain senses, but it does tie NixOS derivation hashes to the extremely fragile fetchTree specification format as pulled out of the lock file which seems like it might unintentionally sign nix implementations up for some really sketchy stability guarantees of flakes

I don't think that the self you have here has full input metadata, but it probably has more than you'd like to dump directly into NixOS derivation hash stability guarantees.

The reason this was written the way it was originally is to avoid depending on any of these details and just produce a simple store path dependency that just works. If you're able, maybe you can put just a narHash on the path input to avoid throwing too much flake internals into the NixOS derivation hash?

It's a poor precedent to write hacky workarounds to Nix regressions in nixpkgs, but there's certainly a history of them being put in place *anyway*. However, Nix should fix their regressions. 

Is there a bug in NixOS/nix for this behaviour?
