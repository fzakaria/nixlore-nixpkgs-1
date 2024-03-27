From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi-mysql: mark as broken
Date: Wed, 27 Mar 2024 09:53:39 +0000
Message-ID: <299449.c2022346751@nixpkgs.nixlore.dev>
In-Reply-To: <299449@nixpkgs.nixlore.dev>
References: <299449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299449#issuecomment-2022346751
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build it and it fails saying it can't find luadbi
```
 > ++ luarocks make --deps-mode=all --tree=/nix/store/fx0g1vw1hqgrx73ah8w2i64sn072zhpm-lua5.1-luadbi-mysql-0.7.2-1 /build/luadbi-mysql-0.7.2-1.rockspec
       > Missing dependencies for luadbi-mysql 0.7.2-1:
       >    luadbi 0.7.2 (not installed)
       >
       > luadbi-mysql 0.7.2-1 depends on lua >= 5.1, < 5.4 (5.1-1 provided by VM: success)
       > luadbi-mysql 0.7.2-1 depends on luadbi 0.7.2 (not installed)
       > mkdir: cannot create directory '/homeless-shelter': Permission denied
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - failed downloading https://luarocks.org/manifest-5.1
       > Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.1 - failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.1
```
which is listed among the dependencies so sthg fishy is at play here. I will try to have a look to fix it rather than marking it as broken
