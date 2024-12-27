From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuring TLP maximum battery charge and then removing that cap keeps the cap in place
Date: Fri, 27 Dec 2024 00:41:23 +0000
Message-ID: <368451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368451
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

TLP allows setting a maximum battery charge level. When setting it, and then removing this cap, the cap remains in effect until it is added back and explicitly set to a different value.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add the following to your configuration.nux:
```nix
   services.tlp = {
     enable = true;

    settings = {
      START_CHARGE_THRESH_BAT0 = 60;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
   };
```
3. Run `nixos-rebuild switch`
4. Observe that your battery charges to 80% and then stops.
5. Update your configuration to remove the `settings = { ... }` part
6. Run `nixos-rebuild switch`
7. Reboot if you so desire
8. Observe that your battery still only charges to 80%.
9. Update your configuration to add back the `settings`, but set the values to 99 and 100
10. Run `nixos-rebuild switch`
11. Observe your battery is once again charging up to 100% as usual

## Expected behavior

A system with the `settings = {...};` removed behaves identically to a system that never had it set in the first place

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@abbradar @lovesegfault

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368451
