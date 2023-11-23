From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Thu, 23 Nov 2023 19:58:39 +0000
Message-ID: <266362.rc1403696297@nixpkgs.nixlore.dev>
In-Reply-To: <266362.rc1403657272@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev> <266362.rc1403657272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#discussion_r1403696297
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -894,6 +894,37 @@ expectEqual \
> [...]
> +checkFileset 'fileFilter (file:
> +  all file.hasExt [
> +    "b.c.d"
> +    "c.d"
> +    "d"
> +  ]
> +) ./.'
> +

This is covered with the `file.hasExt "a"` test, yes, `gitignore` is treated as an extension! Should be added to the docs though :)
