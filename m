From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: remove mdDoc from `nixos/modules`
Date: Mon, 01 Apr 2024 21:31:32 +0000
Message-ID: <300745.c2030592839@nixpkgs.nixlore.dev>
In-Reply-To: <300745@nixpkgs.nixlore.dev>
References: <300745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300745#issuecomment-2030592839
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you do that with just `sed`?
Because you have trunks that
- drop newlines in `inherit (lib)` that should stay
- add a comma between the most right key of `inherit`s and the semicolon (`;`)
- change e.g. 
	```nix
	enable = mkEnableOption (
	  lib.mdDoc ''
	    lorem ipsum
	  ''
	);
	```
	
	into
	
	```nix
	enable = mkEnableOption ( ''
	    lorem ipsum
	  ''
	);
	```
- replace `mkEnableOption (mdDoc "lorem ipsum");` with `mkEnableOption ( "lorem ipsum");` 
- and likely other formatting related issues

How about deferring this until `nixfmt` (RFC 166) has been run tree-wide?
Or how about a more sophisticated script, if you believe this is worth the effort?
