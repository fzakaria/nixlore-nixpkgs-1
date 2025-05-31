From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: add extra passthru
Date: Sat, 31 May 2025 16:48:16 +0000
Message-ID: <412568.c2925429592@nixpkgs.nixlore.dev>
In-Reply-To: <412568@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568#issuecomment-2925429592
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know what the existing `passthru` variable is for?

I'm not very familiar with the inner workings of how kernels are composed, but I took this as a chance to take a deeper dive and here is what I understand so far:
- First, [generic.nix](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/generic.nix) creates an [overridableKernel](https://github.com/NixOS/nixpkgs/blob/46990a57903249ec1c3d63f096484c4489fbdd15/pkgs/os-specific/linux/kernel/generic.nix#L23)
  - An `overridableKernel` does what it says: it takes an attrset with generic kernel attributes (version, features, ...) and makes them overridable, but the basis of this is a [kernel](https://github.com/NixOS/nixpkgs/blob/46990a57903249ec1c3d63f096484c4489fbdd15/pkgs/os-specific/linux/kernel/generic.nix#L275) (which is also [overridable](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/manual-config.nix#L48))
  - A `kernel` [recursively updates](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/manual-config.nix#L557) two `passthru`s: one inherits [commonMakeFlags](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/manual-config.nix#L577) and another [inherits some attributes](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/manual-config.nix#L186).
  - So basically, a [kernel](https://github.com/NixOS/nixpkgs/blob/46990a57903249ec1c3d63f096484c4489fbdd15/pkgs/os-specific/linux/kernel/generic.nix#L275) is an override for [manual-config.nix](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/manual-config.nix) in order to set kernel-specific details (e.g. `meta.maintainers`), as opposed to the default ones.
- Second, we [override the result](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/generic.nix#L297), but for attributes and not arguments. Specifically, we compose a [final passthru](https://github.com/NixOS/nixpkgs/blob/59138c7667b7970d205d6a05a8bfa2d78caa3643/pkgs/os-specific/linux/kernel/generic.nix#L300).
  - This combines the [previously-created passthru](https://github.com/NixOS/nixpkgs/blob/0e9a65448cf6b246ed67bbc43dcc3e2fdba9f1cf/pkgs/os-specific/linux/kernel/manual-config.nix#L186) with a bunch of other attributes
  - I suppose the redundancy here for some of the attributes is to ensure that kernel-specific values are applied. For example, if you remove [isZen](https://github.com/NixOS/nixpkgs/blob/59138c7667b7970d205d6a05a8bfa2d78caa3643/pkgs/os-specific/linux/kernel/generic.nix#L309) here, then you will have the wrong result when you evaluate: 
    ```
    nix-repl> linux_zen.passthru.isZen
    false
    ```
    Whereas when it's set, you get:
    ```
    nix-repl> linux_zen.passthru.isZen
    true
    ```
- Finally, all of this is composed into a [buildLinux](https://github.com/NixOS/nixpkgs/blob/46990a57903249ec1c3d63f096484c4489fbdd15/pkgs/top-level/linux-kernels.nix#L894) function, which is then used to [create kernel detivations](https://github.com/NixOS/nixpkgs/blob/59138c7667b7970d205d6a05a8bfa2d78caa3643/pkgs/os-specific/linux/kernel/xanmod-kernels.nix#L32).

To conclude, a kernel derivation's `passthru` is always internally composed, so setting something like `passthru.updateScript` is not propagated to the final `passthru`, which this PR essentially fixes.

> BTW, I think `passthru` is a better name than `extraPassthru`.

I just tried to keep things consistent with `extraMeta` (which I don't know why it was called that way, either). I don't mind either name, but I'd like to hear what the other maintainers prefer as well and possibly agree on one of them.
