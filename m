From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME staging updates 2025-03-14
Date: Thu, 08 May 2025 01:58:38 +0000
Message-ID: <389927.c2861216171@nixpkgs.nixlore.dev>
In-Reply-To: <389927@nixpkgs.nixlore.dev>
References: <389927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389927#issuecomment-2861216171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected an issue I have with a missing cursor in Firefox in certain situations to
```
baaf1ce0b60479e3bc3f7d92e7ae474dded48ed5 is the first bad commit
commit baaf1ce0b60479e3bc3f7d92e7ae474dded48ed5 (HEAD)
Author: Jan Tojnar <jtojnar@gmail.com>
Date:   Tue Mar 11 23:25:53 2025 +0000

    gtk3: 3.24.48 → 3.24.49
    
    https://gitlab.gnome.org/GNOME/gtk/-/compare/3.24.48...3.24.49

 pkgs/development/libraries/gtk/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
If you are using Firefox, can you try to reproduce it by visiting https://702.rip/? Hovering over the image makes the mouse cursor disappear for me.
