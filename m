From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard issues since upgrading to 23.11
Date: Sun, 03 Dec 2023 13:29:25 +0000
Message-ID: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Various keyboard related things broke:
* my custom xkbd layout broke in wayland environments (did not test X11)
* the "de" keymap in the tty loaded via `loadkeys` is missing "öäü".

### Steps To Reproduce
testing the "de" keymap in the tty: just execute `loadkeys de` in a tty window and try to type "öäü".

for my custom keyboard, I have:
```
  # Configure keymap in X11
  services.xserver.extraLayouts = {
    de-lsgtmod = {
      description = "German (less-than as modifier)";
      languages = [ "de" ];
      # Best documentation seems to be: https://www.charvolant.org/doug/xkb/html/node5.html#SECTION00053000000000000000
      # Also, look at similar keyboard configurations.
      #
      # GNOME wayland is currently bugged. For layers >= 5 to work, it is
      # necessary to have the layout in the **first position**.
      # See also: https://gitlab.gnome.org/GNOME/mutter/-/issues/790
      symbolsFile = pkgs.writeText "de-lsgtmod" ''
        partial alphanumeric_keys modifier_keys keypad_keys
        xkb_symbols "de-lsgtmod" {
            include "latin(type4)"
            name[Group1]="German (less-than as modifier)";
            key.type[Group1] = "EIGHT_LEVEL_LEVEL_FIVE_LOCK";
            key <TLDE>  { [dead_circumflex, degree,	U2032,    U2033	] };
            key <AE02>  { [         2,   quotedbl,  twosuperior,    oneeighth ]	};
            key <AE03>  { [         3,    section, threesuperior,    sterling ]	};
            key <AE04>  { [         4,     dollar,   onequarter,     currency ]	};
            key <AE07>  { [         7,      slash,    braceleft, seveneighths, backslash ]	};
            key <AE08>  { [         8,  parenleft,  bracketleft,    trademark, bracketleft ]	};
            key <AE09>  { [         9, parenright, bracketright,    plusminus, bracketright ]	};
            key <AE11>  {type[Group1]="FOUR_LEVEL_PLUS_LOCK",  symbols[Group1]=[ssharp, question, backslash, questiondown, 0x1001E9E ]};
            key <AE12>  { [dead_acute, dead_grave, dead_cedilla,  dead_ogonek ]	};
            key.type[Group1] = "EIGHT_LEVEL_ALPHABETIC_LEVEL_FIVE_LOCK";
            key <AD03>  { [         e,          E,     EuroSign,     EuroSign ]	};
            key <AD06>  { [         z,          Z,    leftarrow,          yen ]	};
            key <AD07>  { [         u,          U,    downarrow,      uparrow, less ]	};
            key <AD08>  { [         i,          I,   rightarrow,     idotless, greater ]	};
            key <AD11>  { [udiaeresis, Udiaeresis, dead_diaeresis, dead_abovering ] };
            key.type[Group1] = "EIGHT_LEVEL_LEVEL_FIVE_LOCK";
            key <AD12>{ [      plus,   asterisk,   asciitilde,  macron ]	};
            key.type[Group1] = "EIGHT_LEVEL_ALPHABETIC_LEVEL_FIVE_LOCK";
            key <AC02>  { [         s,          S,                U017F,     U1E9E    ] };
            key <AC06>  { [         h,          H,      hstroke,      Hstroke, bar ]	};
            key <AC07>  { [         j,          J,        dead_belowdot, dead_abovedot, braceleft ] };
            key <AC08>  { [         k,          K,          kra,    ampersand, braceright ]	};
            key <AC09>  { [         l,          L,      lstroke,      Lstroke, at ]	};
            key.type[Group1] = "EIGHT_LEVEL_LEVEL_FIVE_LOCK";
            key <AC10>{ [odiaeresis, Odiaeresis, dead_doubleacute, dead_belowdot ] };
            key <AC11>{ [adiaeresis, Adiaeresis, dead_circumflex, dead_caron ] };
            key.type[Group1] = "EIGHT_LEVEL_ALPHABETIC_LEVEL_FIVE_LOCK";
            key <AB01>  { [         y,          Y,       guillemotright,    U203A 	] };
            key <AB02>  { [         x,          X,        guillemotleft,    U2039 	] };
            key <AB04>  { [         v,          V,   doublelowquotemark, singlelowquotemark ]	};
            key <AB05>  { [         b,          B,  leftdoublequotemark, leftsinglequotemark ] };
            key <AB06>  { [         n,          N, rightdoublequotemark, rightsinglequotemark, asciitilde ]	};
            key.type[Group1] = "EIGHT_LEVEL_LEVEL_FIVE_LOCK";
            key <AB08>  { [     comma,  semicolon,       periodcentered,     multiply	] };
            key <AB09>  { [    period,      colon,                U2026,     division 	] };
            key <AB10>  { [     minus, underscore,               endash,     emdash	] };
            key <BKSL>  { [numbersign, apostrophe, rightsinglequotemark,   dead_breve ]	};
            include "kpdl(comma)"
            include "level3(ralt_switch)"
            include "level5(lsgt_switch)"
        };
      '';
    };
  };

  # Use my layout
  services.xserver.layout = "de-lsgtmod"; # will make this the default in KDE Plasma.
```
### Expected behavior
the "de" keymap should have the öäü letters.
my custom keyboard should make the "<" key on a german keyboard a modifier key such that "<"+"jkui78" will type "{}<>[]".

### Screenshots
n/a

### Additional context
issues all occurred after upgrading to 23.11. I tried to figure out if anyone on the internet has similar issues, but I did not really find anything.

This may be an issue that is not NixOs specific.

The waylands I used where my custom keyboard map is broken are: KDE and LabWC

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.1115.5de0b32be6e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271866
