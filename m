From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `specialArgs`
Date: Sat, 27 Jun 2026 16:52:22 +0000
Message-ID: <410812.c4819355618@nixpkgs.nixlore.dev>
In-Reply-To: <410812@nixpkgs.nixlore.dev>
References: <410812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410812#issuecomment-4819355618
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `moduleInputs` may also mean "inputs available to modules (used in this configuration)", this can also be okay IMO. `configurationInputs` also sounds nice, but shifts the focus to the config.

I think the deciding factor between `module…` and `configuration…` is about the intended use of *`specialArgs`*. Because AFAIK & IMO nixpkgs is not really using it (aside to avoid an infinite recursion), I would look at the expected convention for external modules:
* Are externally provided modules supposed to ask its users to supply required dependencies via `moduleInputs`?
* Or are those supposed to provide their dependencies themselves? Where a "higher level dependency overwriting system" (e.g. flake `follows` mechanic) would be required if users would like to keep control?
  * in this scenario, I think `configurationInputs` is better as it concludes that it should only be relied upon by users/devs who can set it (i.e. the ones defining the configuration)

With modules I publish for others to use, I try to follow the second paradigm for making it easier for its users (and because flake `follows` does exist). But for most of my "internal" modules, I do just supply everything I need via `specialArgs`, making it probably harder for others to re-use those modules if they want to, but making it a lot easier for me to make the inputs I need available where I want them.
