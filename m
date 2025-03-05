From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 17:17:34 +0000
Message-ID: <387308.rc1981847654@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc1981824045@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc1981824045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981847654
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    else
> +      ''
> +        wrapProgram $out/bin/roc --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
> +      '';
> +
> +  # skip running rust tests, due to:
> +  #   zig AccessDenied error github.com/ziglang/zig/issues/6810
> +  doCheck = false;

Nice, thanks, I'll check that out.
The full test suite may take up substantial CI time; ~25 mins, should I just run a small subset of tests?
