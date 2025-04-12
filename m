From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdr10plus: init at 2.1.3
Date: Sat, 12 Apr 2025 05:32:37 +0000
Message-ID: <389935.rc2040569654@nixpkgs.nixlore.dev>
In-Reply-To: <389935.rc1998022152@nixpkgs.nixlore.dev>
References: <389935@nixpkgs.nixlore.dev> <389935.rc1998022152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389935#discussion_r2040569654
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
> @@ -31,9 +35,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +    text = ''
> +      nix-update ${finalAttrs.pname}
> +      src="$(nix eval -f . --raw ${finalAttrs.pname}.src)"
> +      libver="$(tq -f "$src/hdr10plus/Cargo.toml" package.version)"
> +      nix-update ${hdr10plus.pname} --version "$libver"
> +    '';
> +  });

oh I see that it's only for updating the version of hdr10plus. Thanks!
