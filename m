From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:01:00 +0000
Message-ID: <336849.rc1771200082@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771200082
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pid-fan-controller/package.nix b/pkgs/by-name/pi/pid-fan-controller/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  rustPlatform,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage {
```

**non-blocking suggestion:** Replace this with a `let...in` statement and `inherit` as needed. This is in accordance with best practices from the [Nix documentation](https://nix.dev/guides/best-practices.html) and #315337.

That said, since it's such a simple package, feel free to keep `rec` and mark this as resolved.
