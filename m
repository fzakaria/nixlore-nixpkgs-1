From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: fix darwin build
Date: Wed, 13 Dec 2023 14:19:20 +0000
Message-ID: <273421.rc1425423521@nixpkgs.nixlore.dev>
In-Reply-To: <273421.patch.634efac01469@nixpkgs.nixlore.dev>
References: <273421@nixpkgs.nixlore.dev> <273421.patch.634efac01469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273421#discussion_r1425423521
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wamr/default.nix b/pkgs/development/interpreters/wamr/default.nix
> @@ -31,8 +31,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.asl20;
>      mainProgram = "iwasm";
>      maintainers = with maintainers; [ ereslibre ];

```suggestion
    maintainers = with maintainers; [ ereslibre ];
    platforms = platforms.unix;
```

No rebuild on darwin (`10.rebuild-darwin: 0` in labels) without platforms set.
