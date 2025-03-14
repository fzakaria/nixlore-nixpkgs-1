From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 14 Mar 2025 00:37:44 +0000
Message-ID: <388067.c2723017502@nixpkgs.nixlore.dev>
In-Reply-To: <388067@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#issuecomment-2723017502
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 , I made a patch that makes a patch that puts makes it use the right paths: https://github.com/beardhatcode/nixpkgs/commit/3d0d4473ae83b0bbc68df5b1813849ebc4b34b83

In essence, I manually patch lib/Settings/SystemConfig.php with patch, to get the paths from the nix store. 

https://github.com/beardhatcode/nixpkgs/blob/3d0d4473ae83b0bbc68df5b1813849ebc4b34b83/pkgs/servers/nextcloud/packages/apps/memories.nix#L68-L93

With that it works for me I can now watch my videos transcoded to 480p (anything more is too slow because I do not have a GPU).

The patch can likely go into `patches` but I did no t have time to fix that now
