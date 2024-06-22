From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS KDE plasma emojis missing in notifications
Date: Sat, 22 Jun 2024 21:54:54 +0000
Message-ID: <321826.c2184201887@nixpkgs.nixlore.dev>
In-Reply-To: <321826@nixpkgs.nixlore.dev>
References: <321826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321826#issuecomment-2184201887
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > can you try display 👋 or 👋🏽?
> 
> It's also working.
> 
> ![image](https://private-user-images.githubusercontent.com/14816024/341996813-5fb37ea1-17c0-47ec-abb4-e8425040defc.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTkwOTA1NzQsIm5iZiI6MTcxOTA5MDI3NCwicGF0aCI6Ii8xNDgxNjAyNC8zNDE5OTY4MTMtNWZiMzdlYTEtMTdjMC00N2VjLWFiYjQtZTg0MjUwNDBkZWZjLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA2MjIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNjIyVDIxMDQzNFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTA3MDM0NzdiMWNkOTI0MzQzNjVlNjhkMzcxN2IxYTRmZGU3MWRhYTNjYmMxMGM2OTgyZGEzNWI2NDQ4MDE2MTQmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.3C64chS-piWSgS5zTHw_F5xkI1WyDXIseQfKTf5zKNI)
> 
> > according to [here](https://superuser.com/a/1800211) its a [Qt bug](https://bugreports.qt.io/browse/QTBUG-80434)
> 
> That explains why it's monochrome instead of colorful ones. But it seems your issue is that they do not render at all, which seems to be a font selection issue.
> 
> Could you try also explicitly specifying a default emoji font by `fontconfig.defaultFonts.emoji = [ "Noto Color Emoji" ];` ?

oh ok, it's a problem with my config, I should have guessed 😆
Immediately disabling my fonts configuration doesn't seem to get rid of the problem. I'll try to remove parts of my configuration and pin down the problem and report back

adding `fonts,fontconfig.defaultFonts.emoji = [ "Noto Color Emoji" ];` didnt help
```nix
    environment.systemPackages = with pkgs; [
      noto-fonts-color-emoji
    ];

    fonts.packages = with pkgs; [
      noto-fonts-color-emoji
    ];

    fonts.fontconfig.defaultFonts.emoji = [ "Noto Color Emoji" ];
```
