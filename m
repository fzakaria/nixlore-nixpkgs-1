From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.refery: init at 2.1.0 and maintainers: add rostan-t
Date: Tue, 16 Jan 2024 04:25:13 +0000
Message-ID: <280798.rc1452913684@nixpkgs.nixlore.dev>
In-Reply-To: <280798.patch.d04bb2d74f72@nixpkgs.nixlore.dev>
References: <280798@nixpkgs.nixlore.dev> <280798.patch.d04bb2d74f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280798#discussion_r1452913684
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refery/default.nix b/pkgs/development/python-modules/refery/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # No tests yet
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Functional testing tool";
> +    homepage = "https://github.com/RostanTabet/refery";
> +    maintainers = with maintainers; [ rostan-t ];

```suggestion
		mainProgram = "refery";
    maintainers = with maintainers; [ rostan-t ];
```
setting mainProgram to the binary name is nice for things like `lib.getExe` or `nix run` so they don't have to guess.
