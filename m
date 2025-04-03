From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 11:29:02 +0000
Message-ID: <395656.rc2026805603@nixpkgs.nixlore.dev>
In-Reply-To: <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2026805603
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +        ]
> +      } \
> +      --prefix GI_TYPELIB_PATH : ${
> +        lib.makeSearchPath "lib/girepository-1.0" [
> +          gtk3
> +        ]
> +      } \
> +      --prefix PYTHONPATH : "$out/share/better-control:${python3Packages.makePythonPath propagatedBuildInputs}"

I'm not sure this is the correct way to do this...
