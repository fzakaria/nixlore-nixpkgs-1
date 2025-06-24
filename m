From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 08:17:52 +0000
Message-ID: <419487.rc2163266288@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2163254998@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2163254998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2163266288
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +              # Remove 'lib/' prefix and prepend '$out/lib/'
> +              target_relative_path="''${dest_path#lib/}"
> +              target_install_dir="$out/lib/$target_relative_path"
> +              target_mode=444
> +              ;;
> +          var/*)
> +              # Remove 'var/' prefix and prepend '$out/var/'
> +              target_relative_path="''${dest_path#var/}"

Those are on purpose. They are escaping sequence in nix string literals. See https://nix.dev/manual/nix/2.29/language/string-interpolation
