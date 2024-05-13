From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Mon, 13 May 2024 18:21:31 +0000
Message-ID: <310847.rc1598873171@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1598873171
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,42 @@
> [...]
>      mainProgram = "agrep";
>      homepage = "https://www.tgries.de/agrep/";
> -    license = licenses.isc;
> -    platforms = with platforms; linux ++ darwin;
> +    maintainers = with lib.maintainers; [ momeemt ];
> +    changelog = "https://github.com/Wikinaut/agrep/blob/${rev}/CHANGES";
> +    license = lib.licenses.isc;
> +    platforms = with lib.platforms; linux ++ darwin;

```suggestion
    platforms = lib.platforms.unix;
```

It looks like they are not restricted to Linux and Darwin.
