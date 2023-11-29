From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Wed, 29 Nov 2023 15:55:33 +0000
Message-ID: <270664.c1832186114@nixpkgs.nixlore.dev>
In-Reply-To: <270664@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#issuecomment-1832186114
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I don't know if this is due to your packaging or the program itself, but on plasma5 wayland when I open the binary it stays like this: ![Screenshot_20231128_151303](https://private-user-images.githubusercontent.com/150680976/286359861-35d1a840-604a-4301-8c5c-8a7801920720.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTEiLCJleHAiOjE3MDEyNDA3MjUsIm5iZiI6MTcwMTI0MDQyNSwicGF0aCI6Ii8xNTA2ODA5NzYvMjg2MzU5ODYxLTM1ZDFhODQwLTYwNGEtNDMwMS04YzVjLThhNzgwMTkyMDcyMC5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBSVdOSllBWDRDU1ZFSDUzQSUyRjIwMjMxMTI5JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDIzMTEyOVQwNjQ3MDVaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT02ZDNhYWIyYjE2Y2ViZTYzMTYwYzRiMDY0NWM1MzFlMTllYTcxNGI0NzEwOWViNTY4OTgwNTk5MTIyZjFhNzgzJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZhY3Rvcl9pZD0wJmtleV9pZD0wJnJlcG9faWQ9MCJ9.L-uGqKxz_ztpwMfQbSxhnUFjMpXIO4yMVPJ6dpe4JTw) It gives me these errors on the terminal:
> > > ```
> > > Gtk-Message: 15:12:50.426: Failed to load module "colorreload-gtk-module"
> > > Gtk-Message: 15:12:50.427: Failed to load module "window-decorations-gtk-module"
> > > Could not determine the accessibility bus address
> > > Gtk-Message: 15:12:50.516: Failed to load module "colorreload-gtk-module"
> > > Gtk-Message: 15:12:50.516: Failed to load module "window-decorations-gtk-module"
> > > Cannot get default EGL display: EGL_BAD_PARAMETER
> > > Cannot create EGL sharing context: invalid display (last error: EGL_SUCCESS)
> > > 
> > > (WebKitWebProcess:225599): Gdk-ERROR **: 15:12:50.562: The program 'WebKitWebProcess' received an X Window System error.
> > > This probably reflects a bug in the program.
> > > The error was '167'.
> > >   (Details: serial 178 error_code 167 request_code 150 (unknown) minor_code 21)
> > >   (Note to programmers: normally, X errors are reported asynchronously;
> > >    that is, you will receive the error a while after causing it.
> > >    To debug your program, run it with the GDK_SYNCHRONIZE environment
> > >    variable to change this behavior. You can then get a meaningful
> > >    backtrace from your debugger if you break on the gdk_x_error() function.)
> > > ```
> > > 
> > > 
> > >     
> > >       
> > >     
> > > 
> > >       
> > >     
> > > 
> > >     
> > >   
> > > Also I noticed that even though you're setting the platform-hint to auto the app opens on a xwayland window.
> > 
> > 
> > ```
> > * But it worked for me, try reopening once
> >   ![Screenshot from 2023-11-29 12-16-35](https://private-user-images.githubusercontent.com/127038896/286502005-4cfcdbca-a063-4b91-9441-f9b48861c621.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTEiLCJleHAiOjE3MDEyNjIyNDgsIm5iZiI6MTcwMTI2MTk0OCwicGF0aCI6Ii8xMjcwMzg4OTYvMjg2NTAyMDA1LTRjZmNkYmNhLWEwNjMtNGI5MS05NDQxLWY5YjQ4ODYxYzYyMS5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBSVdOSllBWDRDU1ZFSDUzQSUyRjIwMjMxMTI5JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDIzMTEyOVQxMjQ1NDhaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1jNGRiYTFiNDZiZTM0ZjY4NGM2NDZhMjQ5NzhiNjExYTU2ZTU4ODVkN2Y3YzVkYzQ4NzQ2NmRiNzE0MDRlNDA5JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZhY3Rvcl9pZD0wJmtleV9pZD0wJnJlcG9faWQ9MCJ9.XL4i6EDhI76XphjoqdKJwkv-l_TLzY8VCuubi8TngYA)
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > OR try this config
> > ```nix
> > { lib
> > , fetchurl
> > , appimageTools
> > }:
> > 
> > let
> >   pname = "caido";
> >   version = "0.29.2";
> >   src = fetchurl {
> >     url = "https://storage.googleapis.com/caido-releases/v${version}/caido-desktop-linux-v${version}-e0f8102b.AppImage";
> >     hash = "sha256-4PgQK52LAX1zacmoUK0muIhrvFDF7anQ6sx35I+ErVs=";
> >   };
> >   appimageContents = appimageTools.extractType2 { inherit pname src version; };
> > 
> > in appimageTools.wrapType2 {
> >   inherit pname src version;
> > 
> >   extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libthai ];
> > 
> >   extraInstallCommands = ''
> >     mv $out/bin/${pname}-${version} $out/bin/${pname}
> >     install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
> >     substituteInPlace $out/share/applications/caido.desktop \
> >       --replace 'Exec=AppRun' 'Exec=${pname}'
> >     install -m 444 -D ${appimageContents}/caido.png \
> >       $out/share/icons/hicolor/512x512/apps/caido.png
> >   '';
> > 
> >   meta = with lib; {
> >     description = "A lightweight web security auditing toolkit.";
> >     homepage = "https://caido.io/";
> >     license = licenses.unfree;
> >     maintainers = with maintainers; [ octodi ];
> >     platforms = [ "x86_64-linux" ];
> >   };
> > }
> > ```
> 
> I tested on a VM, altough it works it is still not using wayland.

I am unable to launch it as a native wayland window suggest me a config if you know.
