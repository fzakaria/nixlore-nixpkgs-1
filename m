From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Mon, 20 Nov 2023 00:01:32 +0000
Message-ID: <266362.c1818023213@nixpkgs.nixlore.dev>
In-Reply-To: <266362@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#issuecomment-1818023213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> lib.fileset.fileFilter (file:
>   lib.elem file.ext [ "nix" "hs" ]
> ) ./.
> ```

What about `tar.gz`?
How about:

```nix
lib.fileset.fileFilter (file:
  file.hasExt "hs" || file.hasExt "nix"
) ./.
```

```nix
lib.fileset.fileFilter (file:
  ! file.hasExt "tar.gz"
) ./.
```
