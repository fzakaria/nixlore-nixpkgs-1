From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eww 0.6.0 string truncation problems?
Date: Thu, 02 May 2024 19:07:06 +0000
Message-ID: <308473.c2091307085@nixpkgs.nixlore.dev>
In-Reply-To: <308473@nixpkgs.nixlore.dev>
References: <308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308473#issuecomment-2091307085
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, you're right! There *is* eww 0.6.0 in master, although it didn't make it into unstable yet. I built the package and, indeed,

- truncation is broken
- the version is incorrectly reported

So the truncation was fixed, as you mention, after the release, and the reported version [was not bumped by the time the 0.6.0 release happened](https://github.com/elkowar/eww/blob/v0.6.0/crates/eww/Cargo.toml#L3). That [was fixed, too, after the 0.6.0 release](https://github.com/elkowar/eww/commit/8397744f403c87ab39523b4bf9e0216ad444f1bb).

If you can't wait, for it, i'd recommend you use the package output from the eww flake. I personally have been using it for a while and it works correctly (let me know if you need help, i'm on the matrix server with the same username). For now, I guess this issue can be closed because both are upstream bugs and the fixes will make it into a future release.
