From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test for nix-env regressions
Date: Sat, 23 Mar 2024 11:32:27 +0000
Message-ID: <297629.c2016461427@nixpkgs.nixlore.dev>
In-Reply-To: <297629@nixpkgs.nixlore.dev>
References: <297629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297629#issuecomment-2016461427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env is to be deprecated and not really recommend to be used. I think it is not worthwhile to invest more time into trying to keeps its broken mechanics working especially with the big footguns it has. Also it would hinder innovation and reworks.

> * allows upgrading individual packages (useful for users with slow internet connections)

This is a big footgun as NixOS doesn't guarantee binary combability when doing this and mixing different glib/driver/etc versions often results in strange and byzantine errors. Also this speaks against the NixOS philosophy of having one true source to your configuration.

> allows easy installation of local derivations (useful for installing packages not yet included in any package sets)

It is trivial to do pkgs.callPackage on a downloaded file from a PR and include that in your configuration. 

> there's actually not that much surface area to test, it's basically just changes to meta.priority and derivation names.

pname can change and enforcing them to be stable just for nix-env would hindere so many tasks (like normalizing pnames in python packages but I doubt that with the current structure how pythonPackages's pname are generated even works good with nix-env) and the correct stable interface nix has is the attr for which we also create aliases when changing. Tools that use pname are broken by design and should be fixed instead.
