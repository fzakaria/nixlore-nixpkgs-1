From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft: 0.8.6 -> 0.9.4, add cloudripper as maintainer
Date: Wed, 27 Nov 2024 13:17:13 +0000
Message-ID: <359088.rc1860645223@nixpkgs.nixlore.dev>
In-Reply-To: <359088.patch.f9afd9e5f3b7@nixpkgs.nixlore.dev>
References: <359088@nixpkgs.nixlore.dev> <359088.patch.f9afd9e5f3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359088#discussion_r1860645223
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
> @@ -1,21 +1,34 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    btrfs-progs
> +    gpgme
> +  ];

```suggestion
  buildInputs = [
    gpgme
  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
    btrfs-progs
  ];
```
