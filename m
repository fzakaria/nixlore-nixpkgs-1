From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpeach: fix GCC 14 build
Date: Mon, 06 Jan 2025 18:52:16 +0000
Message-ID: <371495.c2573713693@nixpkgs.nixlore.dev>
In-Reply-To: <371495@nixpkgs.nixlore.dev>
References: <371495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371495#issuecomment-2573713693
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies, replacing function in source file is not a solution, and should be avoided. That does more damage than we think.

Simply ignoring the error isn't a good solution either, this just means CC couldn't find the required function, which can lead to undefined behaviour. 

Another thing I can think of is that, sometimes we forget that a specific version of a app can only be compatible with a version of a dependency, in which case this is `puredata`. Could the definition of `error` function lie within a header file provided/used to be provided by the `puredata` package?

I remember being on a similar situation with `jack1`. `celt_encoder_create` function (which was being imported from celt) in the jack1 source had an entirely different definition and arg type in later versions of celt. We could've just ignored the error but this would've broken the jack1 package in some way or another. (https://github.com/NixOS/nixpkgs/commit/9e93bb5054e38e1028de935262fb55730aabe853)

I inspected the source of celt and turned out 0.7 was the most appropriate. And it fixed the build. 


TLDR: my point is that are we perhaps using a different version of a dependency or missing a dependency?
