From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmsb: fix configure error
Date: Sun, 03 Mar 2024 12:27:55 +0000
Message-ID: <292916.c1975144326@nixpkgs.nixlore.dev>
In-Reply-To: <292916@nixpkgs.nixlore.dev>
References: <292916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292916#issuecomment-1975144326
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>     rmsb = [ pkgs.rPackages.rstantools ];
> ```
Did this go in packagesWithNativeBuildInputs? If yes, it should achieve the same thing. Except that you'll have rstantools in the final R env. I created an isolated R env with rstantools for the `./configure` script _only_.  That way, it doesn't get propagated into other environments where it's not needed.

I'm trying to find out whether it should be listed in the LinkingTo section of the DESCRIPTION file, and whether it would change anything for us if it was.
