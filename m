From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-games: init at 1.10.2
Date: Mon, 08 Apr 2024 17:43:59 +0000
Message-ID: <301397.c2043317074@nixpkgs.nixlore.dev>
In-Reply-To: <301397@nixpkgs.nixlore.dev>
References: <301397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301397#issuecomment-2043317074
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has a custom way of installing rofi plugins:

if you don't have `home-manager`, then you can change
```nix
environment.systemPackages = [
  ...
  pkgs.rofi
];
```
to
```nix
environment.systemPackages = [
  (pkgs.rofi.override { plugins = [ pkgs.rofi-games ]; })
];
```

It's a bit easier if you have `home-manager`:
Add this to your home manager config:
```nix
programs.rofi = {
  enable = true;
  plugins = [ pkgs.rofi-games ];
};
```
You will also need to select the theme when calling rofi

Obviously `pkgs.rofi-games` doesn't yet exist outside of this PR, so you might need to use overlays, or any other method.
Here's an example:
first copy the file from this PR to your config directory and set `plugins` accordingly:
```nix
plugins = [ (pkgs.callPackage ./rofi-games.nix {}) ];
```

I haven't tested what I've written here, but should be correct.
