From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Thu, 08 Aug 2024 21:44:04 +0000
Message-ID: <320346.rc1710334042@nixpkgs.nixlore.dev>
In-Reply-To: <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev> <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346#discussion_r1710334042
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsmap/package.nix b/pkgs/by-name/dn/dnsmap/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    autoreconf -i
> +  '';
> +
> +  configureFlags = [ "--prefix=$(out)" ];
> +
> +  buildInputs = [
> +    autoconf
> +    automake

Cross compiling is failing:

> nix build .#pkgsCross.aarch64-multiplatform.dnsmap

![image](https://github.com/user-attachments/assets/f878227f-0e99-4cc3-b328-b3d8f8fdb94c)

You should have enabled `strictDeps`:
> strictDeps = true;

Then, you have to add `autoconf`, `automake` to `nativeBuildInputs`.

Note:
- `buildInputs` is for runtime dependencies.
- `nativeBuildInputs` is for build-time dependencies.

I confirm this fixes cross compiling.
