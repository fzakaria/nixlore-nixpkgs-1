From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add nix.settings.extra-system-features
Date: Tue, 18 Feb 2025 05:30:39 +0000
Message-ID: <382766.c2664651526@nixpkgs.nixlore.dev>
In-Reply-To: <382766@nixpkgs.nixlore.dev>
References: <382766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382766#issuecomment-2664651526
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR; I wanted to let the readers of `nix.settings.system-features` documentation know of `extra-system-features` and then I took that a step further and created `nix.settings.extra-system-features`.

Providing a value for `nix.settings.system-features` overrides its default option value, which is currently a list of several features. To merely add to that list, one can provide the addition features as the value of `nix.settings.extra-system-features`. To be clear, these are passed to Nix in its configuration file with no further processing. It is Nix that puts the extra ones on top of the base ones.

So, the value of the `extra-system-features` in NixOS is similar to the upstream Nix option that it represents; being able to merely add on top of `system-features`. Although I'm not sure what the _upstream_ default value for `system-features` is.

But that value is already provided by this NixOS module, because `nix.settings` is freeform. I'm already using `nix.settings.extra-system-features` myself and I imagine others do, as well. The value suggested by this PR is type checking and documentation. In particular, a user who reads the documentation for `nix.settings.system-features` and does not know of the existence of the upstream `extra-system-features` might assume that the only way to add additional features is to do:
```nix
nix.settings.system-features = [
  "<explicitly provide>"
  "<the default features>"
  "add-some-feature"
];
```
which carries the risk of missing out on future default features.

This PR adds a documentation reference from `nix.settings.system-features` to `nix.settings.extra-system-features`.
