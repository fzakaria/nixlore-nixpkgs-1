From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` interprets the `executables` argument unexpectedly (installs all executables when `executables` is an empty list)
Date: Sun, 10 Mar 2024 08:04:31 +0000
Message-ID: <294661.c1987137074@nixpkgs.nixlore.dev>
In-Reply-To: <294661@nixpkgs.nixlore.dev>
References: <294661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294661#issuecomment-1987137074
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After debugging it appears that this is being caused by these lines

https://github.com/NixOS/nixpkgs/blob/32d81c082310d52eb0aaee392847157b2a95eb58/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh#L46-L48


The if condition for `executables` does not succeed, as it is empty, so it goes onto the `else` block. Now `read` is iterating over each path given by `find` and spitting out any executable seen in `${installPath-$out/lib/$pname}`, then it gets wrapped by `wrapDotnetProgram`
