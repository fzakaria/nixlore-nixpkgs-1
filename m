From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: code-cursor
Date: Tue, 18 Jun 2024 12:02:53 +0000
Message-ID: <309541.c2175934747@nixpkgs.nixlore.dev>
In-Reply-To: <309541@nixpkgs.nixlore.dev>
References: <309541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309541#issuecomment-2175934747
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```nix
> > pkgs.appimageTools.wrapType2 {
> >           pname = "cursor";
> >           version = "0.1.0";
> > 
> >           src = pkgs.fetchurl {
> >             url = "https://downloader.cursor.sh/linux/appImage/x64";
> >             hash = "sha256-Fsy9OVP4vryLHNtcPJf0vQvCuu4NEPDTN2rgXO3Znwo=";
> >           };
> >         }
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
> > heres a start if u wanna try it if it complains change the hash to the thing it expects idk if there are versioned urls for this thing so that the hash is not a problem
> > on another note this thing is so slow like no extensions (except the builtin vim mode) and it is slow and stutters on my machine and idk why vscode works fast compared to it but idk mby im doing something wrong
> 
> Thank you for the suggestion.
> 
> I've gone another route to avoid the hash thing because the AppImage is being updated quite frequently. I have a module cursor.nix with a shell script:
> 
> ```nix
> {pkgs, homeDir ? pkgs.lib.getHome} :
> pkgs.writeShellScriptBin "cursor" ''
>     # Find the latest cursor AppImage in ~/Applications
>     echo "Home Directory: ${homeDir}"
>     cursor_app="$(find ${homeDir}/Applications -maxdepth 1 -name 'cursor*.AppImage' | sort | tail -n 1)"
>     if [[ -f "$cursor_app" ]]; then
>         # Execute the AppImage if found
>         appimage-run "$cursor_app" "$@"
>     else
>         echo "Cursor AppImage not found or not executable in ~/Applications."
>         exit 1
>     fi
> ''
> ```
> 
> and in my packages.nix I install it:
> 
> ```nix
>     (callPackage ./shellscripts/cursor.nix {
>       # inherit pkgs;
>       homeDir = "${homeDir}";
>     })
> ```
> 
> When I get prompted for an update in the cursor app, I download the latest AppImage and the shell script takes care of the rest. Still a manual download step involved. But imo better than having to rebuild twice because of the hash error.

yea makes sense - im not using it actively and just wanted to quickly check it out
