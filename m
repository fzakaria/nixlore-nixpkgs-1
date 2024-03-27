From: "U2C9727A4" <U2C9727A4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: tcmalloc issue in older native source games
Date: Wed, 27 Mar 2024 18:19:03 +0000
Message-ID: <292139.c2023511040@nixpkgs.nixlore.dev>
In-Reply-To: <292139@nixpkgs.nixlore.dev>
References: <292139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292139#issuecomment-2023511040
X-GitHub-Login: U2C9727A4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also affects SteamVR: [ValveSoftware/SteamVR-for-Linux#579 (comment)](https://github.com/ValveSoftware/SteamVR-for-Linux/issues/579#issuecomment-1907231748)
> 
> New version of Mesa uses `aligned_alloc`, which isn't implemented in TF2/SteamVR provided `tcmalloc.so`, thus this memory allocation is done using NixOS's glibc
> 
> However, after Mesa finished using this allocation, it tries to free memory using `tcmalloc.so`, and `tcmalloc` has no idea about this allocation, because it was done by other allocator (`Attempt to free invalid pointer`)
> 
> > Thats weird, If i use an older generation TF2 launches perfectly fine, but not on a newer generation
> 
> This is caused by updated Mesa.

Was the developers of mesa notified about this bug?
