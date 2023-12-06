From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: fix build with newer vala
Date: Wed, 06 Dec 2023 00:40:13 +0000
Message-ID: <272321.rc1416476574@nixpkgs.nixlore.dev>
In-Reply-To: <272321.patch.fe2ff1d4a8b7@nixpkgs.nixlore.dev>
References: <272321@nixpkgs.nixlore.dev> <272321.patch.fe2ff1d4a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272321#discussion_r1416476574
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
> @@ -41,6 +42,15 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  # FIXME: this patch fixes the compilation error with newer vala. This code is not present anymore, so next release should fix this.
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/musicinmybrain/notejot/commit/c6a7cfcb792de63fb51eb174f9f3d4e02f6a2ce1.patch";
> +      hash = "sha256-dexPKIpUaAu/p0K2WQpElhPNt86CS+jD0dPL5+CTl4I=";
> +    })
> +  ];

```suggestion
  patches = [
    # Fixes compilation errors in new Vala compiler. Remove in the next version.
    (fetchpatch {
      url = "https://github.com/musicinmybrain/notejot/commit/c6a7cfcb792de63fb51eb174f9f3d4e02f6a2ce1.patch";
      hash = "sha256-dexPKIpUaAu/p0K2WQpElhPNt86CS+jD0dPL5+CTl4I=";
    })
  ];
```
