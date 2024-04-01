From: "thegleich" <thegleich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deepin not launching programs
Date: Mon, 01 Apr 2024 22:19:16 +0000
Message-ID: <300256.c2030671835@nixpkgs.nixlore.dev>
In-Reply-To: <300256@nixpkgs.nixlore.dev>
References: <300256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300256#issuecomment-2030671835
X-GitHub-Login: thegleich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the assist. Managed to pinpoint the problem.

The problem was indeed in ```ExecSearchPath```, specifically I had paths such as ```/home/g//.nix-profile/bin``` (notice the double-slash).

This double-slash was a product of having an extra slash in ```users.users.$user.home``` directory variable. 
I specified the home directory (wrongly) as ```/home/user/``` instead of ```/home/user```. 
This caused ```PATH``` to contain paths with double-slashes which when passed to systemd through ```ExecSearchPath``` fail parsing and process never gets launched.
