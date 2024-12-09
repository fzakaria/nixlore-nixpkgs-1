From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Mon, 09 Dec 2024 21:31:32 +0000
Message-ID: <363724.c2529563006@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-2529563006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. I can reproduce and see the following in the journal:

```
Dec 09 21:26:14 nixos gjs[2504]: JS ERROR: Error: Requiring Gdk, version 3.0: Typelib file for namespace 'Gdk', version '3.0' not found
                                 require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
                                 @gi://Gdk:3:25
Dec 09 21:26:14 nixos gjs[2504]: Module file:///run/current-system/sw/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/gsconnect-preferences threw an exception
```

This is a Nixpkgs packaging bug. Since we do not have FHS, we need to patch `preferences.js` to insert the path to typelib path explicitly.
