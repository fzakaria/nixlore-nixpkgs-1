From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Fri, 15 Dec 2023 19:43:09 +0000
Message-ID: <271483.c1858403013@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1858403013
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's an alternative method which fixes all Source 1 games without modifying launch options.
> 
>     * Pros: Doesn't pollute system libraries, No LD_PRELOAD, Same solution on all Linux platforms
> 
>     * Cons: Might break other Linux native games if they don't like gperftools?
> 
> 
> ```
> (steam.override { extraLibraries = pkgs: [ pkgs.gperftools ]; })
> ```

Sad, I tried this and I can't manage to make it work, I have checked with `steam-run ldconfig -p` if the libraries got overridden and yeah, I can see `libtcmalloc_minimal.so` exist but TF2 still crashes
