From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: fix build with newer vala
Date: Sat, 02 Dec 2023 11:54:21 +0000
Message-ID: <271543.rc1412788658@nixpkgs.nixlore.dev>
In-Reply-To: <271543.patch.4a4f913117de@nixpkgs.nixlore.dev>
References: <271543@nixpkgs.nixlore.dev> <271543.patch.4a4f913117de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271543#discussion_r1412788658
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
> @@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
>      libgee
>    ];
>  
> +  # FIXME: test if next release fixes this
> +  patches = [ ./new-vala.patch];

```suggestion
  patches = [ 
    ./new-vala.patch 
  ];
```

Can this be `fetchpatch`ed?
