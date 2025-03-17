From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdr10plus: init at 2.1.3
Date: Mon, 17 Mar 2025 06:29:19 +0000
Message-ID: <389935.rc1998022152@nixpkgs.nixlore.dev>
In-Reply-To: <389935.patch.3409067258bb@nixpkgs.nixlore.dev>
References: <389935@nixpkgs.nixlore.dev> <389935.patch.3409067258bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389935#discussion_r1998022152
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

is this change even required anymore? We are inheriting the hashes of `hdr10plus` from `hdr10plus_tool`
