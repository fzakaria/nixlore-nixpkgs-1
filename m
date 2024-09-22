From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sun, 22 Sep 2024 02:19:37 +0000
Message-ID: <341717.c2365420984@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2365420984
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is secondary to the other reasons to remove this module, but further to my point about overlays exposing a great deal of power but making it legible what you’re doing when you opt in to their drawbacks: unless I’ve missed something in my search, the only places in NixOS that set `nixpkgs.overlays` for you are the `installation-device.nix` profile, `programs.ccache.packageNames`, and `environment.noXlibs`.

The first is because of [a hack](https://github.com/NixOS/nixpkgs/pull/339199) that was added in a hurry recently to deal with an ISO size issue. Thankfully, it’s just one package, the profile is for a specialized use case rather than something you’d want to enable on a general NixOS system, and as Hydra builds and tests installer images, we have assurances that that overlay is always working in the context it’s designed for. Still, it would be good to get rid of it at some point, perhaps by switching to `disallowedRequisites` to prevent further leaks relating to that package, as was proposed in the development room on Matrix at the time due to the problems of setting an overlay like that.

`programs.ccache.packageNames` is an opt‐in mechanism where the user explicitly enumerates the packages they want to be in the overlay, just like `nixpkgs.overlays` itself. I’m not sure how widely the option is used – the fact that the example references a package that hasn’t built in years and has since been removed makes me wonder – and at the very least the documentation could definitely be better, as `ccacheStdenv` is impure and has a bunch of awkward trade‐offs, but it only makes sense to use this option for packages you would be compiling manually anyway, and the scope is limited to packages you list yourself. I’ve never seen a support query as a result of using this module. It has non‐trivial logic in it, so it’s less suitable for copying to downstream configurations.

`environment.noXlibs` is *unique* in being a NixOS option that overlays Nixpkgs with an opinionated set of packages and package options. We support overlaying the package set, but in basically every other case relating to it we offer mechanism, not policy, and it’s not at all standard for NixOS options to add specific overlays for you, given the significant trade‐offs involved and the impossibility of constructing non‐trivial ones that work correctly in the general case. It belongs in the realm of user configuration and opinionated downstream add‐on profiles, not in the NixOS tree.
