From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: throw on unsupported system src access
Date: Fri, 05 Apr 2024 16:56:06 +0000
Message-ID: <301704.c2040261298@nixpkgs.nixlore.dev>
In-Reply-To: <301704@nixpkgs.nixlore.dev>
References: <301704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301704#issuecomment-2040261298
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> actually, why not factor this off into a lib function? that way if we want to make it do something different in the future (like not throwing an error at all) it's less code to change.

thought about this but i don't think there is too much benefit to a library function other than not having to re-write the message text on every use.  the `or throw` seems standard across nixpkgs and there is not currently a list of common exceptions  / errors so adding `unsupportedSystemError = system: throw "msg txt ${system}";`  would be the first and getting buy in and performing treewide replacement is out of the scope of this change, in my opinion. not sure what the different behavior would be but the throw happens on assignment to various types so if not generating an exception not sure what other correct use case is.   

> 
> additionally, for downloading native binaries, shouldn't we be using targetPlatfrom instead if hostPlatform? the "cross compilation" logic seems fairly simple in these cases: just download the binaries for the target platform.

`hostPlatform` is correct. that is where the binaries run.

https://nix.dev/tutorials/cross-compilation.html#platforms
> When compiling code, we can distinguish between the build platform, where the executable is built, and the host platform, where the compiled executable runs.
