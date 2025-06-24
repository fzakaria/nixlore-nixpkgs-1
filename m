From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 08:12:12 +0000
Message-ID: <419487.rc2163254998@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2163254998
X-GitHub-Login: copilot-pull-request-reviewer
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

The use of double single quotes at the beginning of the variable assignment appears extraneous and may lead to unexpected path names. Consider verifying if these extra quotes are intended or if they can be removed for clarity.
```suggestion
              target_relative_path="${dest_path#usr/share/}"
              target_install_dir="$out/share/$target_relative_path"
              target_mode=444
              ;;
          usr/bin/*)
              # Remove 'usr/bin/' prefix and prepend '$out/bin/'
              target_relative_path="${dest_path#usr/bin/}"
              target_install_dir="$out/bin/$target_relative_path"
              target_mode=555
              ;;
          etc/*)
              # Remove 'etc/' prefix and prepend '$out/etc/'
              target_relative_path="${dest_path#etc/}"
              target_install_dir="$out/etc/$target_relative_path"
              target_mode=444
              ;;
          lib/*)
              # Remove 'lib/' prefix and prepend '$out/lib/'
              target_relative_path="${dest_path#lib/}"
              target_install_dir="$out/lib/$target_relative_path"
              target_mode=444
              ;;
          var/*)
              # Remove 'var/' prefix and prepend '$out/var/'
              target_relative_path="${dest_path#var/}"
```
