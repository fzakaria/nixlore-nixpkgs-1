From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 13:19:49 +0000
Message-ID: <352029.c2444208652@nixpkgs.nixlore.dev>
In-Reply-To: <352029@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#issuecomment-2444208652
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For testing the packages I usually run this:
> > ```nix
> > nix-shell -E 'with import <nixpkgs> {}; callPackage ./pkgs/by-name/wp/wprs/package.nix {}'
> > ```
>
> Hey but
>
> ![image](https://private-user-images.githubusercontent.com/42209822/381134814-10da71e3-4b1b-46ee-a71b-77a5e430e717.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzAyMDc2NjcsIm5iZiI6MTczMDIwNzM2NywicGF0aCI6Ii80MjIwOTgyMi8zODExMzQ4MTQtMTBkYTcxZTMtNGIxYi00NmVlLWE3MWItNzdhNWU0MzBlNzE3LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDEwMjklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQxMDI5VDEzMDkyN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWQ0ZGEyYjQ5OTI0N2U1YTgwNTc2MzcyMDYwMGMwNTBkOTZkMzU4NTU3N2M4ZDAwOWZmMjdjYjFiNjQxYzY4NTUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.7seNR2f1XElNRhJvNcPIrx9DdnseoK0lIrZZLBHILbk)
>
> This is making me difficult.

I could be doing something wrong, but I feel like in some cases there are inconsistencies in how they behaves.
I have noticed that in some packages, the binaries in ./result don't have all the runtime dependencies in place.
but adding the app into my configuration.nix or running the ./result/bin files from the nix-shell works. So I assumed that was enough.

If it's because of missing wrappers, I can look into it to fix it for the other packages that I added as well. I'm sure we previously merged packages that where giving similar errors when you directly run the bin files.
