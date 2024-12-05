From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Thu, 05 Dec 2024 08:05:55 +0000
Message-ID: <360101.c2519521278@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-2519521278
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in my experience the other portal implementations provided by xdg-desktop-portal-gnome (e.g. `org.freedesktop.impl.portal.Access`) also don't work in DEs like sway. i don't think it's expected for x-d-p-gnome to work outside of gnome.

if all you need is the FileChooser portal, however, you don't actually need x-d-p-gnome for that: Nautilus already provides the dbus `org.freedesktop.impl.portal.FileChooser`, x-d-p just needs a way to know that:
```nix
nautilus.overrideAttrs (super: {
  postInstall = (super.postInstall or "") + ''
    mkdir -p $out/share/xdg-desktop-portal/portals
     cat > $out/share/xdg-desktop-portal/portals/nautilus.portal <<EOF
     [portal]
     DBusName=org.gnome.Nautilus
     Interfaces=org.freedesktop.impl.portal.FileChooser
     EOF
  '';
})
```
put that on `environment.systemPackages` and then tell x-d-p to use the `nautilus` portal:
```nix
xdg.portal.config = {
  niri = {
    "org.freedesktop.impl.portal.FileChooser" = "nautilus";
  };
};
```
if this would meet your needs i wonder if we should ask Nautilus devs to provide a `nautilus.portal` file like that (and if this isn't what you need, then sorry for the noise!). i don't track the project enough to know if Nautilus implementing `org.freedesktop.impl.portal.FileChooser` is temporary, or something to rely on.
