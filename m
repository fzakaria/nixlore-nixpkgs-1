From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Tue, 10 Dec 2024 15:06:11 +0000
Message-ID: <363336.c2531944754@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2531944754
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't know if the flake.lock is supposed to have multiple nixpkgs but it points to my flake.nix being weird somehow.

I think this is fine. Your other inputs just use a slightly different version of nixpkgs. You could add `.follows=...` to them like you have for home manager if it bothers you but it's not really needed imo.

I see you're using `nixos-unstable` which is slightly behind `nixpkgs-unstable`.  The OpenSSL patch just made it to nixos-unstable overnight (for me) so try updating the flake again. 
The commit you're on looks like it's from before the patch was merged, by about an hour.

If that doesn't fix it, could you try disabling the onedrive service in your flake, running a garbage collect, then re-enabling the service?
