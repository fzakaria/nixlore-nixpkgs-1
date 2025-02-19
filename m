From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Wed, 19 Feb 2025 23:19:35 +0000
Message-ID: <376590.c2669982763@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2669982763
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the correct solution would be to fix both importCargoLock and fetchCargoVendor, but only the parts that are not part of the FOD/FODs. (So the `postFetch`-based fix should not be part of the final solution.)

---



> 5. Last sentence in this [comment](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2631136498), suggest to get rid (part of?) of the BASH code and invoke Python instead (although, from the comment, it is not clear to me how to handle the original issue with dangling symlinks).
>    (I wouldn't know how to do this.)


When writing my comment I was thinking of swapping the `cp -prvL "$tree/" $out` call to something like:
```
python -c 'import sys; import shutil; shutil.copytree(sys.argv[1], sys.argv[2], ignore_dangling_symlinks=True)' "$tree" "$out"
```

IMO this is much more readable than the many one letter flags passed to `cp` & friends.

---

Btw I haven't been able to track down where in the upstream package resolution/vendoring logic do dangling symlinks get removed, but AFAICT they are doing something similar to `ignore_dangling_symlinks` (invalid links gets removed, valid links are resolved).
