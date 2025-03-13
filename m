From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Thu, 13 Mar 2025 23:52:13 +0000
Message-ID: <387308.rc1994444249@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc1981824045@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc1981824045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1994444249
X-GitHub-Login: SigmaSquadron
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

Nope, feel free to run the whole thing. The more tests the better.
