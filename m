From: "Brogolem35" <Brogolem35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Sat, 10 Feb 2024 09:36:59 +0000
Message-ID: <287764.c1937002672@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002672
X-GitHub-Login: Brogolem35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unsetting the LF_PRELOAD seems to do the trick, but it feels not like a solution but a work-around.
> 
> @Brogolem35 could you elaborate, what were the contents of `LD_PRELOAD` and why/how was it set?
> 
> Could you confirm that you had an `LD_PRELOAD` set which forced the newer (Archlinux's) libstdc++ to be loaded, but not the newer libc?

I used set it in .zshrc with `export LD_PRELOAD=/usr/lib/libstdc++.so.6`.

The reason why I set it was that for some reason the matplotlib that was shipped by conda required it to work.
