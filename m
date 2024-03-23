From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools?= =?utf-8?q?_(gitk_&_git-gui).?=
Date: Sat, 23 Mar 2024 23:26:48 +0000
Message-ID: <296232.c2016629935@nixpkgs.nixlore.dev>
In-Reply-To: <296232@nixpkgs.nixlore.dev>
References: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232#issuecomment-2016629935
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the explanation.
I added the following snippet which caused the git package to be rebuilt:
```nix
nixpkgs.overlays = [
  (final: prev: {
    gitFull = prev.gitFull.overrideAttrs (old: {
      buildInputs = old.buildInputs ++ [ awthemes ];
    });
  })
];
```

But it didn’t solve the problem. I think it might be because:
- Git does not pass the updated `TCLLIBPATH` to the underlying `wish` executable
- The underlying `wish` executable isn’t aware of `awtheme`
- `awtheme` cannot be made a dependency of `tk` (which provides `wish`) as it depends itself on `tk`.

Still, I tried removing the `tk` dependency from `awthemes` and add it to `tk`’s build input. I wasn’t expecting that so much would be rebuilt (opencascade, kicad, freecad, python3.11 just to name a few). This reminded me of my Gentoo days :D 

After a long while (and disabling `freecad`, `kicad` and overriding pytest-benchmark python’s attribute to disable `test_calibration`) I can confirm that while incorrect (wrt dependency definitions), this did fix the issue.
 
1. Does that meant that `wish` should be made into another package so that its `buildInputs` (and more specifically its `TCLLIBPATH`) can be overriden ?
2. If I open a PR for `awthemes`, what would be most sensical way to get all packages providing a TCL binary to get their `TCLLIBPATH` (and consequently wrappers) updated accordingly?
