From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Deprecation detection mechanism for NixOS module options
Date: Sun, 15 Jun 2025 14:11:52 +0000
Message-ID: <416984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416984
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to reuse configuration across work and home; servers, laptops, and desktops; or any other combination of use cases; is one of the great strengths of NixOS. But sometimes it is, for whatever reason, necessary to use different versions of NixOS on different machines. To enable reuse in this situation, it may be pragmatic to use `?`, `optionalAttrs`, `mkMerge`, and similar functionality to keep old and new configuration close together. For example:
```nix
{
  hardware = {
    # omitted
  } // lib.optionalAttrs (config.hardware ? pulseaudio) { pulseaudio.enable = false; };
  services = {
    # omitted
  } // lib.optionalAttrs (config.services ? pulseaudio) { pulseaudio.enable = false; };
}
```
This is pretty easy to maintain, but does mean that as long as `config.hardware.pulseaudio` is deprecated, but not yet removed, Nix will emit a "\`hardware.pulseaudio' has been renamed to \`services.pulseaudio'." warning every time it evaluates this configuration.

After a quick discussion on [Matrix](https://matrix.to/#/#users:nixos.org) it became clear that there is no reliable way to detect whether an option is deprecated. The heuristics which came up were to either check whether the description starts with "Alias of " (literally whether the description is 'set to "Alias of <other option>"'), or whether the option used to have `visible = true` and now has `visible = false`. Since neither of these will work in _every_ situation, I propose to add a deprecation detection mechanism so that the code can be changed in minimal ways while retaining backwards compatibility _and_ avoiding spurious warnings. I'm not sure how it should work, but one option might be a `deprecated` flag, so that the first conditional above would instead read like this:
```nix
lib.optionalAttrs (!options.hardware.pulseaudio.deprecated) { pulseaudio.enable = false; };
```
Another option would be some internal flag and a function like `isDeprecated`, which might result in code looking like this:
```nix
lib.optionalAttrs (!lib.isDeprecated options.hardware.pulseaudio) { pulseaudio.enable = false; };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416984
