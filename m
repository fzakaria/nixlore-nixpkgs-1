From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unionfs-fuse: 2.2 -> 3.6
Date: Tue, 07 Jan 2025 22:52:06 +0000
Message-ID: <371691.r2535524065@nixpkgs.nixlore.dev>
In-Reply-To: <371691@nixpkgs.nixlore.dev>
References: <371691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371691#pullrequestreview-2535524065
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since we're changing this file anyway:
```
  meta = with lib; {
    broken = stdenv.hostPlatform.isDarwin;
    description = "FUSE UnionFS implementation";
    homepage = "https://github.com/rpodgorny/unionfs-fuse";
    license = licenses.bsd3;
    platforms = platforms.unix;
    maintainers = with maintainers; [ orivej ];
  };
}
```
```
  meta =  {
    broken = stdenv.hostPlatform.isDarwin;
    description = "FUSE UnionFS implementation";
    homepage = "https://github.com/rpodgorny/unionfs-fuse";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.unix;
    maintainers = [ lib.maintainers,orivej ];
  };
}
```
The `with lib;` patten is discouraged.
