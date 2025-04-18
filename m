From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/nixos/modules/services/ttys/kmscon.nix : add package override option
Date: Fri, 18 Apr 2025 21:09:18 +0000
Message-ID: <399859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399859
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the proposed module

Please add these options to kmscon module:

- a `package` override option to the module to ease replacing the `kmscon` package the module use by nix-unstable version with a custom build flag (see example below).
- a `buildFlags` option to allow adding custom build flag to kmscon package (`nixos/modules/services/web-apps/youtrack.nix` has an example of how to do this)
- a `loginCommand` option to allow setting a custom value for `${pkgs.shadow}/bin/login` (for future proofing when something like [uutils/login](https://github.com/uutils/login) is available)

I'd like to replace default `kmscon` package with a custom build:
Currently, I use this overlay:

```nix
  nixpkgs.overlays = [ (final: prev: {
    unstable = import nixpkgs-unstable { system = prev.system; };
    kmscon = final.unstable.kmscon.overrideAttrs ({
        mesonFlags = [ "-Dbackspace_sends_delete=true" ];
    });
  })];
```

but I find it cumbersome. A package override option would ease replacing the kmscon package the service use.

Something like this:

```nix
  options.services.kmscon = {
    package = lib.mkOption {
      description = ''
        Package to use.
        
        For example, to send ^? instead of ^H when pressing backspace in kmscon:

        pkgs.kmscon.overrideAttrs ({ mesonFlags = [ "-Dbackspace_sends_delete=true" ]; });
      '';
      type = lib.types.package;
      default = pkgs.kmscon;
      defaultText = lib.literalExpression "pkgs.kmscon";
    };
  };

  config = mkIf cfg.enable {
    systemd.packages = [ ${cfg.package} ];
    systemd.services."kmsconvt@" = {
        serviceConfig.ExecStart = [
        ""
        ''
          ${cfg.package}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --seats=seat0 --no-switchvt --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}
        ''
      ];
    };
  };
```



### Additional context

I want to use [Zellij](https://zellij.dev/) in kmscon, but by default, backspace sends `^H` in kmscon, with is a Zellij shortcut.

See:

- [Backspace ^H vs ^?. How to know \#136 @ Kmscon's GitHub](https://github.com/dvdhrm/kmscon/issues/136).
- [it produces "^H" when I hit \[backspace\] on kmscon login phase #69
  @ Kmscon's GitHub](https://github.com/dvdhrm/kmscon/issues/69).

Setting `backspace_sends_delete=true` at build time change kmscon behavior to send `^?` when backspace is pressed.

### Notify maintainers

@omasanori 
@infinisil 

Thank you for your work on this package. I'm very new to NixOS and i'ven't the confidence to propose a clean working patch (I might produce an ugly one...)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399859
