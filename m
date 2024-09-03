From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-skip: init at 1.0.1
Date: Tue, 03 Sep 2024 11:59:27 +0000
Message-ID: <339027.rc1741931853@nixpkgs.nixlore.dev>
In-Reply-To: <339027.rc1741928263@nixpkgs.nixlore.dev>
References: <339027@nixpkgs.nixlore.dev> <339027.rc1741928263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339027#discussion_r1741931853
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/ani-skip \
> +      --replace-fail '--script-opts=%s' "--script=$out/share/mpv/scripts/skip.lua --script-opts=%s"
> +
> +    wrapProgram $out/bin/ani-skip \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}

What's the point of this change? Why not just have them as an attribute for flexibility with overrides?
