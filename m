From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goserver: 4.1.0.3 -> 4.1.0.5
Date: Sun, 20 Jul 2025 01:42:36 +0000
Message-ID: <418311.c3092684905@nixpkgs.nixlore.dev>
In-Reply-To: <418311@nixpkgs.nixlore.dev>
References: <418311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418311#issuecomment-3092684905
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR builds, but it doesn't work.
> 
> Errors received via X2Go Client indicate that the paths are broken - they are all nested inside x2goserver-4.1.0.5.
> 
> For example, it's using `/nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11` instead of `/nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11`.

This is a classical symptom of having `DESTDIR` in the install flags, see #65718.

I propose #426799 which focuses only on fixing the build, the package bump can be done later here.
