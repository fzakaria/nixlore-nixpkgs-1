From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Sun, 10 Nov 2024 03:28:45 +0000
Message-ID: <350040.rc1835568794@nixpkgs.nixlore.dev>
In-Reply-To: <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1835568794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpilot/package.nix b/pkgs/by-name/jp/jpilot/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "jpilot";
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "juddmon";
> +    repo = "jpilot";
> +    rev = "v2_0_2";

```suggestion
    rev = "v${lib.replaceStrings [ "." ] [ "_" ] version}";
```

Add `rec` to `stdenv.mkDerivation`
