From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi could not find the Qt platform plugin "xcb" in ""
Date: Sun, 22 Sep 2024 13:56:20 +0000
Message-ID: <309056.c2366801752@nixpkgs.nixlore.dev>
In-Reply-To: <309056@nixpkgs.nixlore.dev>
References: <309056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309056#issuecomment-2366801752
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lippiece 

yes, what you can do is wrap it by overriding the attrs when putting vivaldi in your config:

```nix
# Vivaldi with forceful qt app wrapping
  (vivaldi.overrideAttrs (oldAttrs: {
    dontWrapQtApps = false;
    dontPatchELF = true;
    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.kdePackages.wrapQtAppsHook ];
  }))
 ```
