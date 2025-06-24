From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fluffychat: 1.27.0 -> 2.0.0
Date: Tue, 24 Jun 2025 04:33:14 +0000
Message-ID: <419446.rc2162938396@nixpkgs.nixlore.dev>
In-Reply-To: <419446.patch.7aacfec41eff@nixpkgs.nixlore.dev>
References: <419446@nixpkgs.nixlore.dev> <419446.patch.7aacfec41eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419446#discussion_r2162938396
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -98,29 +85,16 @@ flutter332.buildFlutterApplication (
> [...]
> -      in
> -      ''
> -        rm -r assets/js/package
> -        cp -r '${olmJs}/javascript' assets/js/package
> -      '';
> +
> +    extraWrapProgramArgs = ''
> +      --prefix LD_LIBRARY_PATH : $out/app/fluffychat-linux/lib

Oh, you just added this to solve vodozemac library loading. Fine. But this seems like a general pattern for all dart ffi pubs?
