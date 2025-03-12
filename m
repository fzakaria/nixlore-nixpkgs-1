From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 12 Mar 2025 19:32:39 +0000
Message-ID: <384099.c2718903628@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2718903628
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel a little blindsided by this, as I am not even done traveling after planet Nix and then *boom* it happens after mostly radio silence for 2 weeks. But I'll live with it for now.

For posterity:

> I don't quite understand what @Ericson2314 is proposing? Do you want packages that link against a specific version to use nixVersions.nix_x_y?

Yes. If a package use the unstable C++ interface, that package is by definition, building against a fixed version's interface. To credibly depend on "any version of Nix", a package has to use a stable interface like the CLI or the C API.

> `nixVersions.nix_x_y` doesn't communicate intent

I don't really by the intent argument. If there is an intent here, it is not of the individual package, but of Nixpkgs maintainers trying to ensure that everything that does use the C++ API is using the same Nix version.

I suppose longer term I would like to see the packages that use API not depend on all of Nix, but of the individual libraries they actually use. If one depends on the split packages, it in practice achieves the same thing as depending on a `nixForLinking` -- you can override the everything or CLI `nix` without affecting such packages.

So maybe `nixForLinking` is just temporary until everything uses the split package, and then we can get rid of it.
