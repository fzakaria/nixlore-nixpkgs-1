From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Sun, 11 May 2025 19:06:40 +0000
Message-ID: <405282.c2870054111@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2870054111
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So from my POV:
- as said above, using `mkWrapper` is enough for me at the moment
- I understand @GGG-KILLER that using .override on unwrapped package is not the right way to do it and it causes some inconsistencies in the packages. That being said - I don't plan to use those SDKs for anything else than interactive devShells. Override works well for this case and the only thing I need to maintain and update is a list of urls and hashes for each SDK which is nice.
- I'd like to try to properly package those SDK, but copying a bunch of stuff from nixpkgs that I don't fully understand is a bit too much. My current solution is not perfect, but at least I understand it 😅 

My specific use case (to highlight it) is to have multiple specific versions of SDK (i.e. 8.0.400 + 8.0.403 + 9.0.100 etc.) in one package set and be able to add new ones as soon as they're released. I fullyunderstand this may not be something you want to support or invest time in, but if you do I will gladly help and work on something. Also feel free to close this PR.
