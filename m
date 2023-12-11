From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Mon, 11 Dec 2023 10:07:49 +0000
Message-ID: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixExtensions worked perfectly with Firefox in 23.05.  This no longer works with 23.11.

Minimal working example:
```nix
programs.firefox.enable = true;
programs.firefox.package = pkgs.wrapFirefox pkgs.firefox-esr-unwrapped {
      nixExtensions = [
        (pkgs.fetchFirefoxAddon {
          name = "ublock";
          url =
            "https://codeberg.org/m0p/ublock-origin-mirror/raw/branch/main/ublock_origin-1.52.2.xpi";
          hash = "sha256-6O4/nVl6bULbnXP+h8HVId40B1X9i/3WnkFiPt/gltY=";
          fixedExtid = "uBlock0@raymondhill.net";
        })
      ];
    };
```
Nix complains about missing `requireSigning` attribute:
```
         at /nix/store/a925g39jxwqd96faqrinzc6jz2rw8hsp-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'requireSigning' missing

       at /nix/store/a925g39jxwqd96faqrinzc6jz2rw8hsp-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:122:15:

          121|         throw "Firefox addon name needs to be unique"
          122|       else if browser.requireSigning || !browser.allowAddonSideload then
             |               ^
          123|         throw "Nix addons are only supported with signature enforcement disabled and addon sideloading enabled (eg. LibreWolf)"
```
### Expected behavior
NixExtensions should work with Firefox-esr.  This was the working version in commit https://github.com/NixOS/nixpkgs/blob/effa05c05234c6dfd5c4d336f4331436fe96d83f/pkgs/applications/networking/browsers/firefox/wrapper.nix
```
else if requiresSigning && !lib.hasSuffix "esr" browser.name then
```
### Notify maintainers

@Infinidoge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273509
