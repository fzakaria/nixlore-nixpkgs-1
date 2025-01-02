From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Thu, 02 Jan 2025 21:05:06 +0000
Message-ID: <370162.rc1901259476@nixpkgs.nixlore.dev>
In-Reply-To: <370162.rc1901001677@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.rc1901001677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1901259476
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-/Nf180odZB5X3Fj4cfz0TdYEfGKtkkh4qI9eRfz+meQ=";
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +

Basically you can either replace stuff with `substituteInPlace` on postPatch or make a patch file and add to the patches list. It will be applied automatically. There are plenty of examples in nixpkgs.
