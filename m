From: "MartenBE" <MartenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: eid-mw
Date: Thu, 19 Jun 2025 11:29:32 +0000
Message-ID: <418137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418137
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

The instructions `firefox.override { pkcs11Modules = [ pkgs.eid-mw ]; }` alone aren't really clear as some extra's are needed like the `pcscd` service.

PS: thank you very much for adding this to NixOs: lifesaver! 

### Proposed solution

```markdown
I got it working with the additions below. Perhaps this minimal config could be added as an example:


{ config, pkgs, ... }:

{
    # Don't forget to set a password with ‘passwd’ if necessary.
    users.users.someone = {
        packages = with pkgs; [
            eid-mw
        ];
    };

    programs = {
        firefox = {
            enable = true;
            package = pkgs.firefox.override {
                pkcs11Modules = [
                    pkgs.eid-mw
                ];
            };
        };
    };

    services = {
        pcscd.enable = true; # Necessary for eid-mw
    };
}
```

### Notify maintainers

@bfortz @chvp 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418137
