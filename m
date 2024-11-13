From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: 8.6.0 -> 8.6.1
Date: Wed, 13 Nov 2024 09:03:33 +0000
Message-ID: <355034.c2472900699@nixpkgs.nixlore.dev>
In-Reply-To: <355034@nixpkgs.nixlore.dev>
References: <355034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355034#issuecomment-2472900699
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see this is just a bump, but there's a x86 darwin failure from wrong SDK version. Could you replace the darwin build inputs with `apple-sdk_11` to fix that.
> 
> ```nix
> ++ lib.optionals stdenv.hostPlatform.isDarwin (
>       with darwin.apple_sdk.frameworks;
>       [
>         Carbon
>         Cocoa
>         OpenGL
>         Security
>       ]
>     );
> ```
> to
> 
> ```nix
> ++ lib.optionals stdenv.hostPlatform.isDarwin [
>         apple-sdk_11
>       ];

Yes ! The `ddnet` package also has the same problem, it has the same code base than this package.

I have already tried to fix this problem with this solution, but it is hiding multiple other problems.
