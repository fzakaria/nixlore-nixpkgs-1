From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Fri, 15 Dec 2023 12:36:48 +0000
Message-ID: <273059.rc1427930091@nixpkgs.nixlore.dev>
In-Reply-To: <273059.rc1427922315@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev> <273059.rc1427922315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#discussion_r1427930091
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  decent-sampler = stdenv.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchzip {
> +      # dropbox link: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\
> +
> +      url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
> +      sha256 = "sha256-O/0R70tZOmSGgth6nzt4zPiJr1P8890uzk8PiQGnC6M=";

borgo also identifies a hash mismatch here:

```
error: hash mismatch in fixed-output derivation '/nix/store/vf1z2cly6kzd9par02zfqbral6nf8rw4-source.drv':
         specified: sha256-O/0R70tZOmSGgth6nzt4zPiJr1P8890uzk8PiQGnC6M=
            got:    sha256-lTp/mukCwLNyeTcBT68eqa7aD0o11Bylbd93A5VCILU=
```
