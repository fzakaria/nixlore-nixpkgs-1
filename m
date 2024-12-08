From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cargonode: init at 0.1.2
Date: Sun, 08 Dec 2024 11:29:28 +0000
Message-ID: <361643.rc1874767795@nixpkgs.nixlore.dev>
In-Reply-To: <361643.patch.9fa93980e8a9@nixpkgs.nixlore.dev>
References: <361643@nixpkgs.nixlore.dev> <361643.patch.9fa93980e8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361643#discussion_r1874767795
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "cargonode";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-xzBLuQRyKmd9k0sbBFV5amtFWwKqXR0CEsRv8SHiJcQ=";
> +  };
> +
> +  cargoHash = "sha256-v+Fs2VJrpnIOk9nPRanYYChlR7WOfkXF1kbYOKjOUYc=";
> +
> +  doCheck = false;

If all tests are failed, add `doCheck = false`, otherwise partially disable them. Indicate reason (e.g. require network access) in comment in both cases.

See https://nixos.org/manual/nixpkgs/unstable/#disabling-package-tests
