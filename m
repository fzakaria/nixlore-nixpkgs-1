From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Mon, 16 Dec 2024 15:18:45 +0000
Message-ID: <363724.c2545906208@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-2545906208
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I did a `nix flake update` and a `nixos-rebuild switch`
> 
> That PR probably hasn't reached the `nixos-unstable` branch which you are probably using. See:
> 
> https://nixpk.gs/pr-tracker.html?pr=363911
> 
> Could you please verify that by building `gnomeExtensions.gsconnect` from the exact same Nixpkgs revision, and check the contents of `result/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/__nix-prepend-search-paths.js`?

I rebuilt my system with this PR backported to release-24.11 and see the fixed `.../__nix-prepend-search-paths.js` file, but gnome-extensions-app still fails to do anything when I navigate to GSConnect -> hamburger menu -> Settings.

I get the same error as @jtojnar in `journalctl -f`:

```
Dec 16 16:16:01 whitetip gjs[6554]: JS ERROR: Error: Requiring Gdk, version 3.0: Typelib file for namespace 'Gdk', version '3.0' not found
                                    require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
                                    @gi://Gdk:3:25
Dec 16 16:16:01 whitetip gjs[6554]: Module file:///run/current-system/sw/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/gsconnect-preferences threw an exception
```
