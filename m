From: "martydingo" <martydingo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: looking-glass-client
Date: Mon, 30 Dec 2024 00:12:21 +0000
Message-ID: <368827.c2564876572@nixpkgs.nixlore.dev>
In-Reply-To: <368827@nixpkgs.nixlore.dev>
References: <368827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368827#issuecomment-2564876572
X-GitHub-Login: martydingo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifying to use gcc13 in nativeBuildInputs works. Looking into it it seems that there is a somewhat stale PR in the nanosvg repo that silences the warning causing the error [memononen/nanosvg#256](https://github.com/memononen/nanosvg/pull/256) . This is not my domain and Im unsure on how to best approach this situation.

There's an issue here that's somewhat relevant, I had to pin my nixpkgs to the commit specified within that issue previous to the issue occurring, and both my issue with llvm and this worked, so potentially a connection to a version bump in gcc?  

https://github.com/NixOS/nixpkgs/issues/368672

anywho configuring my nixpkgs input in my flake.nix as per below has worked around the issue for me, 

```
 nixpkgs.url = "github:nixos/nixpkgs/585f76290ed66a3fdc5aae0933b73f9fd3dca7e3"; 
 ```
