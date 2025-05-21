From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 16:54:32 +0000
Message-ID: <409110.c2898625405@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2898625405
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan Re updates:

HTTP does not hurt there, after all, the hashes get checked anyway.

Last time I needed to do it, I did `nix store query --outpath $(nix-instantiate -A pkgs.cacert)`, then `nix copy`'id that path from the Hydra cache, set `security.pki.certificateFiles = [ path ]` to it, `nixos-rebuild switch` to get an old system with up to date certs, and then updated Nixpkgs/`configuration.nix` and then `nixos-rebuild switch` to build the new system.

Which is simpler, IMHO.

But it would have been nicer if I could simply `nixos-rebulid` the new system instead.
