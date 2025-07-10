From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage does an incomplete job of wrapping executables
Date: Thu, 10 Jul 2025 01:34:03 +0000
Message-ID: <423927.c3054894433@nixpkgs.nixlore.dev>
In-Reply-To: <423927@nixpkgs.nixlore.dev>
References: <423927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423927#issuecomment-3054894433
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-posting without mentioning you did so is a bit gauche. [As mentioned on discourse](https://discourse.nixos.org/t/trying-to-diagnose-a-couple-bits-of-weirdness-in-my-derivation-of-my-python-module/66459/4?u=waffle8946), the standard way to handle this is with adding the following to the package attrs:

```nix
nativeBuildInputs = [
  gobject-introspection
  wrapGAppsNoGuiHook
];
dontWrapGApps = true;
makeWrapperArgs = [
  "\${gappsWrapperArgs[@]}"
];
```

If you only want to wrap one of the scripts this way, you can also call `wrapProgram` manually and disable the python build helper's auto-wrapping, though that gets messier.

The python build helper will not automatically do this without those hooks/attrs.
