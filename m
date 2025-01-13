From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Mon, 13 Jan 2025 02:19:15 +0000
Message-ID: <370232.r2545608177@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#pullrequestreview-2545608177
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You *could* just not use lib.extends, but a custom function I have been calling "transforms". It takes in a transformation instead of an overlay.
If that transformation just does `prevAttrs //` at the beginning, it would act exactly like an overlay.
However, since we now explicitly // the `prevAttrs` you could remove some unneeded names from `prevAttrs` before //-ing it.

here's the definition of transforms btw:
```
transforms =
  transformation: rattrs: 
    final: transformation final (rattrs final)
```

And here's lib.extends to compare to
```
extends =
  overlay: rattrs:
    final: rattrs final // overlay final (rattrs final)
 ```
(Note the extra `rattrs final //`) (`rattrs final` is  `prev`)
