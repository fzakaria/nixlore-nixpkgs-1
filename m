From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 09 Jul 2024 17:39:08 +0000
Message-ID: <325844.c2218300065@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2218300065
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was recently enabled in #313982. It seems to be much too flaky on Darwin currently, especially x86; see:
> 
>     * https://hydra.nixos.org/build/264860513/nixlog/8
> 
>     * https://hydra.nixos.org/build/264956149/nixlog/3
> 
>     * https://hydra.nixos.org/build/265094929/nixlog/3
> 
>     * https://hydra.nixos.org/build/264901296/nixlog/3

looking at the logs it seems to me that after out/Release/node gets built and the tests start to run there is another clang++ process that gets run and builds `out/Release/node` in the middle of the tests after which some tests fail to find `out/Release/node` which i assume happens due to the build process unlinking it before re-creating it?

seems odd.
