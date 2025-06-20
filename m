From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-06-19
Date: Fri, 20 Jun 2025 13:35:54 +0000
Message-ID: <418045.c2991682165@nixpkgs.nixlore.dev>
In-Reply-To: <418045@nixpkgs.nixlore.dev>
References: <418045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418045#issuecomment-2991682165
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/417200/files#r2158965904
> 
> Maybe this could fix the `rocks-dev.nvim` checks? IIRC, busted/Penlight don't use luafilesystem if you set the lua interpreter.
> 

Looks like the same error for me. 

> But the luafilesystem issue should probably be investigated too. It should be a transitive dependency of busted via Penlight (which is throwing the error). Penlight throws the error if `require("lfs")` fails - regardless of whether luafilesystem is actually missing or if the `lfs.so` library is broken and failed to load.

Yeah, that was what I was curious about, as well.. I see the dependency linked as a `propagatedBuildInput` but it's not getting picked up in the testing. I believe we have similar issues with the `vimPlugins` stuff, as well. Seems dependency chains aren't getting included for our check phases and we might need to clean some stuff up in that environment.
