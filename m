From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Wed, 15 Jan 2025 05:29:49 +0000
Message-ID: <370232.c2591683997@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#issuecomment-2591683997
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You _could_ just not use lib.extends, but a custom function I have been calling "transforms". It takes in a transformation instead of an overlay. If that transformation just does `prevAttrs //` at the beginning, it would act exactly like an overlay. However, since we now explicitly // the `prevAttrs` you could remove some unneeded names from `prevAttrs` before //-ing it.
> 
> here's the definition of transforms btw:
> 
> ```
> transforms =
>   transformation: rattrs: 
>     final: transformation final (rattrs final)
> ```

This function is similar to the `lib.adaptMkDerivation` in #234651 but without the `functionArgs` stuff.
