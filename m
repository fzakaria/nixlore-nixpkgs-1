From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Thu, 29 Feb 2024 08:57:49 +0000
Message-ID: <292115.c1970689487@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-1970689487
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A caveat with the `extraConfig` option is that due to how it will append to the default `.conf` files provided by the wireplumber package the options will take `lib.types.lines` as opposed to `pkgs.formats.json.type`. Otherwise the module would have to strip outer curly braces and the resulting `.conf` file would be a mix of the lax SPA JSON and strict JSON. That should probably work, but I'm not sure that is that good an approach. With the `extraConfig` options just being strings, users can also just copy parts of the contents of the default `.conf` files as opposed to having to rewrite the default they want to change a sub-attribute of in nix.
