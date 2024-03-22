From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 22 Mar 2024 14:32:48 +0000
Message-ID: <298048.rc1535687616@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1535636936@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1535636936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1535687616
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  version = "7.1.0";
> +  # It is recommended by limine to use the release tarballs instead the git repo.
> +  limineSrc = fetchurl {
> +    url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.gz";
> +    sha256 = "sha256-oaQA461MGVuG7aJri2HyYb6Pu8BXOWTF3Wq/SputQSw=";
> +  };
> +in
> +stdenvNoCC.mkDerivation {

very-nit: At least nix.dev [recommends against rec](https://nix.dev/guides/best-practices#recursive-attribute-set-rec). I've seen this pattern a lot recently:

```nix
stdenv.mkDerivation (finalAttrs: {
  src = fetchFromGitHub {
    owner = "falkTX";
    repo = finalAttrs.pname;
    rev = "v${finalAttrs.version}";
    hash = "sha256-H15T/z/IRfgWdqToTzq2eJ7q3n9Kj44IZXsd4uaipuU=";
  };
  # ...
```

Not sure this is much better. The simple `let` is pretty ok in my view, because it's easy to see what happens (also when overriding it).
