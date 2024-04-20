From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Sat, 20 Apr 2024 20:07:20 +0000
Message-ID: <292115.c2067770039@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2067770039
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got around to finishing this. `extraScripts` now supports putting scripts in any relative path one wishes below `share/wireplumber/scripts`. I've tested both `extraConfig` and `extraScripts` with the example given in `extraScripts`. WirePlumber successfully prints "Hello, world!". I sadly don't really have a better example script, but I hope this is enough to at least show people the syntax for how to add scripts.
`extraConfig` and `extraScripts` now get grouped into their own packages built with `pkgs.buildEnv`. This way you can easily tell where config/script files are coming from with a tool like `nix-tree` (see image below showing the deps of `unit-wireplumber.service` in `user-units` < `etc`).

This is ready for review again now, and I'll squash the commits after that for merging.

Thanks for your help and patience so far :)

![image](https://github.com/NixOS/nixpkgs/assets/34245439/1982b044-ca1b-469f-9cf6-636b6fba057a)
