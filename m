From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clock-tui: init at 0.5.0
Date: Tue, 04 Feb 2025 22:52:21 +0000
Message-ID: <379216.rc1942004701@nixpkgs.nixlore.dev>
In-Reply-To: <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
References: <379216@nixpkgs.nixlore.dev> <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379216#discussion_r1942004701
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-tui/package.nix b/pkgs/by-name/cl/clock-tui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-JbuHwc8sGnwypp+8TTMgT47thZ9+KNhfMBirErxEpW8=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  preFixup = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
