From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 17:49:29 +0000
Message-ID: <354645.rc1837018298@nixpkgs.nixlore.dev>
In-Reply-To: <354645.rc1836727763@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.rc1836727763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837018298
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      # Dependents will rely on the versioned symlinks
> +      ''
> +        install -d $out/lib
> +        find target/release/ \
> +          -maxdepth 1 \
> +          -type l -name 'librpm_sequoia.*' \
> +          -exec cp --no-dereference {} $out/lib/ \;
> +      '';

https://src.fedoraproject.org/rpms/rust-rpm-sequoia/blob/f41/f/rust-rpm-sequoia.spec#_81

This is done manually there too.
