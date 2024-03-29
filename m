From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: accept structured luarocks config
Date: Fri, 29 Mar 2024 18:06:09 +0000
Message-ID: <288669.c2027559540@nixpkgs.nixlore.dev>
In-Reply-To: <288669@nixpkgs.nixlore.dev>
References: <288669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288669#issuecomment-2027559540
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto this PR breaks build of luadbi-mysql package:
```
lua5.2-luadbi-mysql> structuredAttrs is enabled
lua5.2-luadbi-mysql> Running phase: unpackPhase
lua5.2-luadbi-mysql> unpacking source archive /nix/store/npzmjakmxhqyshmr1m33yvb0y6faa9lf-luadbi-73a234c
lua5.2-luadbi-mysql> source root is luadbi-73a234c
lua5.2-luadbi-mysql> Running phase: patchPhase
lua5.2-luadbi-mysql> Running phase: updateAutotoolsGnuConfigScriptsPhase
lua5.2-luadbi-mysql> Running phase: configurePhase
lua5.2-luadbi-mysql> Running phase: buildPhase
lua5.2-luadbi-mysql> Running phase: installPhase
lua5.2-luadbi-mysql> Missing dependencies for luadbi-mysql 0.7.2-1:
lua5.2-luadbi-mysql>    luadbi 0.7.2 (not installed)
lua5.2-luadbi-mysql> luadbi-mysql 0.7.2-1 depends on lua >= 5.1, < 5.4 (5.2-1 provided by VM: success)
lua5.2-luadbi-mysql> luadbi-mysql 0.7.2-1 depends on luadbi 0.7.2 (not installed)
lua5.2-luadbi-mysql> mkdir: cannot create directory '/homeless-shelter': Permission denied
lua5.2-luadbi-mysql> Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.2 - failed downloading https://luarocks.org/manifest-5.2
lua5.2-luadbi-mysql> Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.2 - failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.2
lua5.2-luadbi-mysql> Warning: Failed searching manifest: Failed downloading https://loadk.com/luarocks/manifest-5.2 - failed downloading https://loadk.com/luarocks/manifest-5.2
lua5.2-luadbi-mysql> Error: Could not satisfy dependency luadbi 0.7.2: No results matching query were found for Lua 5.2.

```
