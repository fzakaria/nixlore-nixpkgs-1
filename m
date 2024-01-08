From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda-library-samples: Only enable on Linux, fix channel
Date: Mon, 08 Jan 2024 21:31:44 +0000
Message-ID: <279684.r1810059198@nixpkgs.nixlore.dev>
In-Reply-To: <279684@nixpkgs.nixlore.dev>
References: <279684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279684#pullrequestreview-1810059198
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The more cursed that the linked PR didn't even touch `cuda-library-samples` directly (must've relaxes some filters at the scope level?)

The "package" is in a pretty horrible shape, almost unmaintained, doesn't set neither `platforms` nor `badPlatforms`. It's also somehwat un-packageable: the upstream uses recursive-gnumake which eventually calls cmake.

I also think that `optionalAttrs` is a good way to create more eval erros in the future, but if this fixes Hydra right now we should just merge

Thanks for the ping and for the fix

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
