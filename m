From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 08 May 2025 11:01:30 +0000
Message-ID: <396595.c2862640229@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-2862640229
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more points for discussion / input that I gathered from reading the code, but am not sure I get correctly as I haven't found any documentation on this:
- Is there a specific reason why the `config` attribute is not a normal nixpkgs module that merges via it's types, as they are defined in [pkgs/top-level/config.nix](pkgs/top-level/config.nix)? Something I was thinking of, is that this allows sharing the config attribute set between different nixpkgs instances (i.e. copying it over from your normal nixpkgs to nixpkgs-unstable or a local nixpkgs-dev)
- This might also be the reason why it is a good idea to have a collection of strings in there, instead of jut collecting the packages directly. Is that the case? Is there some other reason?
- Would it be better to assert that packages cannot be set together with the predicate? Or should the two be merged? Or should we allow that the predicate overrides the package list?

I guess there is more, but I would really like some input on these questions to know how to develop this further.

For this I would like to ping @roberth and perhaps @emilazy or some of the contributors who worked on this previously like @Stunkymonkey or @Mic92 or @reckenrode (at least if I interpret the history of these files correctly. Sorry if I don't).
