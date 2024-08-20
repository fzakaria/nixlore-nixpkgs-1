From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Tue, 20 Aug 2024 07:50:48 +0000
Message-ID: <334700.rc1722853661@nixpkgs.nixlore.dev>
In-Reply-To: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1722853661
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = stdenv.mkDerivation {
> +    inherit name version;
> +    src = fetchFromGitHub {
> +      owner = "cloudsftp";
> +      repo = "reSnap";
> +      rev = "v${version}";
> +      hash = "sha256-thVyf1gTDPLQVtZKoWL7SGiWI++ICWqmF/Ar57I3WP8=";
> +    };

Since we're just patching and copying a shell script, we only need these phases:

```suggestion
    };
    phases = [
      "unpackPhase"
      "patchPhase"
      "installPhase"
    ];
```
