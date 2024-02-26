From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _389-ds-base: 2.4.3 -> 2.4.5
Date: Mon, 26 Feb 2024 21:59:26 +0000
Message-ID: <285042.rc1503359207@nixpkgs.nixlore.dev>
In-Reply-To: <285042.patch.17d94493a054@nixpkgs.nixlore.dev>
References: <285042@nixpkgs.nixlore.dev> <285042.patch.17d94493a054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285042#discussion_r1503359207
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
> @@ -37,20 +37,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "389ds";
>      repo = pname;
>      rev = "${pname}-${version}";
> -    hash = "sha256-bUjL1fjzyrq9jjpB/xbRCAISiPBwrlXbbDqT0aLOVOc=";
> +    hash = "sha256-12JCd2R00L0T5EPUNO/Aw2HRID+z2krNQ09RSX9Qkj8=";
>    };

```suggestion
  patches = [
    (fetchpatch {
      name = "fix-32bit.patch";
      url = "https://github.com/389ds/389-ds-base/commit/1fe029c495cc9f069c989cfbb09d449a078c56e2.patch";
      hash = "sha256-b0HSaDjuEUKERIXKg8np+lZDdZNmrCTAXybJzF+0hq0=";
    })
  ];
```

This patch is needed to fix 32bit systems accidentally broken in 2.4.4.
