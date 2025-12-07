From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Sun, 07 Dec 2025 11:32:24 +0000
Message-ID: <418826.rc2596247848@nixpkgs.nixlore.dev>
In-Reply-To: <418826.patch.9df284940994@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.patch.9df284940994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2596247848
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp-over-tcp/package.nix b/pkgs/by-name/ud/udp-over-tcp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cargoHash = "sha256-s72C+7q56dSwrmkUBy871rF1MvPkhg8780S+dN/ETh0=";
> +  cargoBuildFlags = [
> +    "--bins"
> +    "--features"
> +    "clap"
> +  ];
> +

Could you maybe add a short nixos test for this package and add them to a passthru here? This would help a lot when we have to test future updates.

```suggestion
  passthru.tests = {
    inherit (nixosTests) udp-over-tcp;
  };
```
