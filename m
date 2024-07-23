From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Tue, 23 Jul 2024 18:06:58 +0000
Message-ID: <328350.c2245920495@nixpkgs.nixlore.dev>
In-Reply-To: <328350@nixpkgs.nixlore.dev>
References: <328350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328350#issuecomment-2245920495
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ugh, this breakage also hit nixos-24.05 branch (the stable channel).
> 
> Oh, it was a very small (imagemagic) update too: [d35a2e8](https://github.com/NixOS/nixpkgs/commit/d35a2e8d0297d8cc30d1b3a6d2c6a5b66a3cb044) (magemagick: 7.1.1-34 -> 7.1.1-35)

I find it a bit confusing since they state that they follow SemVer (can be seen at the top of the changelog you shared), and yet, most of their releases fall in the "prerelease" category (X.Y.Z-N)  according to [SemVer](https://semver.org/spec/v2.0.0.html#spec-item-9), which indicates that (and I quote): "A pre-release version indicates that the version is unstable and might not satisfy the intended compatibility requirements as denoted by its associated normal version."

So, it follows that we cannot freely track changes to ImageMagick, or else we might break stuff. Not very SemVer friendly, IMHO.
