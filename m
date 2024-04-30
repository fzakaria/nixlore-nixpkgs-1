From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting dconf num-workspaces does nothing
Date: Tue, 30 Apr 2024 22:58:40 +0000
Message-ID: <307965.c2087675321@nixpkgs.nixlore.dev>
In-Reply-To: <307965@nixpkgs.nixlore.dev>
References: <307965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307965#issuecomment-2087675321
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found the right documentation:

1. [The schema](https://github.com/GNOME/gsettings-desktop-schemas/blob/5472213634a26c2f1cc79c34904606b6d1afb083/schemas/org.gnome.desktop.wm.preferences.gschema.xml.in#L197-L206) says the type is "i".
2. [The mapping from the type string, "i", to the actual type](https://docs.gtk.org/glib/struct.VariantType.html#gvariant-type-strings) (my emphasis) says "i" is a "signed 32 bit integer".
3. [nixpkgs](https://github.com/NixOS/nixpkgs/blob/d8b6ceb812e352370e0d069eb50e4379f0667a89/lib/gvariant.nix#L36) shows that `pkgs.lib.gvariant.type.int32 = "i"`, so that's the right connection.
4. Finally, [`mkInt32`](https://github.com/NixOS/nixpkgs/blob/d8b6ceb812e352370e0d069eb50e4379f0667a89/lib/gvariant.nix#L256-L259) is the right type converter.

Finally I get the right response:

```
❯ gsettings get org.gnome.desktop.wm.preferences num-workspaces
1
```
