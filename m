From: "positiveEV" <positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch module: fixing missing ovschema path for db upgrade
Date: Sat, 25 Jan 2025 18:46:48 +0000
Message-ID: <376751.c2614063372@nixpkgs.nixlore.dev>
In-Reply-To: <376751@nixpkgs.nixlore.dev>
References: <376751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376751#issuecomment-2614063372
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not realized that what created the issue is that I set `virtualisation.vswitch.package = pkgs.ovn;`
SInce as you know @pkgdatadir@ is not set by the nix build process the default `/usr/local/share/` is used.
So I guess that I should rather find a way to set  @pkgdatadir@ when building ovs in the ovn package
