From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Wed, 23 Oct 2024 08:21:02 +0000
Message-ID: <337116.rc1812162483@nixpkgs.nixlore.dev>
In-Reply-To: <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1812162483
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  doCheck = false;
> +
> +  postFixup = ''
> +    patchelf $out/bin/outfly \
> +    --add-rpath ${lib.makeLibraryPath runtimeInputs}
> +  '';

Are you sure you need to be using `patchelf`/`runtimeInputs` here? Since you’re building from source, I’d generally expect just adding the relevant libaries to `buildInputs` to do the right thing.
