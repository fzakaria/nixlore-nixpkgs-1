From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workrave: Installed GNOME extension does not work with current GNOME shell
Date: Fri, 04 Jul 2025 01:38:54 +0000
Message-ID: <420671.c3034160441@nixpkgs.nixlore.dev>
In-Reply-To: <420671@nixpkgs.nixlore.dev>
References: <420671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420671#issuecomment-3034160441
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prikhi I think I'm on the path to a proper solution. Here's an overlay that gets Workrave working with the GNOME extension:
```nix
final: prev: {
  workrave = prev.workrave.overrideAttrs (
    finalAttrs: prevAttrs: {     
      configureFlags = (prevAttrs.configureFlags or []) ++ [ "--enable-gnome45" ];
      
      buildInputs = prevAttrs.buildInputs ++ [ prev.gtk4 ];

      patches = (prevAttrs.patches or []) ++ [ ./fix-workrave-paths.patch ];

      postPatch = ''
         substituteInPlace frontend/applets/gnome-shell-45/src/extension.js \
            --subst-var-by workrave_typelib_path "$out/lib/girepository-1.0"

         substituteInPlace backend/src/GSettingsConfigurator.cc \
            frontend/applets/common/src/control.c \
            frontend/applets/common/src/timerbox.c \
            frontend/applets/indicator/src/indicator-workrave.c \
            --subst-var-by workrave_schema_path ${prev.glib.makeSchemaPath "$out" "${prevAttrs.pname}-${prevAttrs.version}"}
      '';
    }
  );
}
```
where `fix-workrave-paths.patch` is [here](https://github.com/user-attachments/files/21048988/fix-workrave-paths_patch.txt).

Obviously, this isn't quite as good as a PR, but it's a start.
