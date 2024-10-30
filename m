From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 13:53:55 +0000
Message-ID: <352304.c2447237181@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2447237181
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just retested it to make sure, and that's still true for me: 
- Working on [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf)
- Already broken on [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6)
- Still broken on #351928 

Unsure how helpful this is, but here's a result of a store diff between fb4afaa (newest known working for now) and 273673e (oldest known broken for now): [alvr-gen-diff4.txt](https://github.com/user-attachments/files/17573771/alvr-gen-diff4.txt)

I was talking with @eyJhb on the nix gaming room on Matrix, and we have no idea how to do the bisect thing to figure out which commits exist between [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6)’s parent and [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf)’s parent so we could try those and know exactly which commit broke ALVR. If there's a way of listing that on GitHub or something, or if someone better at git could try doing the bisect, that'd be very helpful
