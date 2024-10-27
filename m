From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 11:22:45 +0000
Message-ID: <351062.rc1818066280@nixpkgs.nixlore.dev>
In-Reply-To: <351062.r2397508963@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.r2397508963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1818066280
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mem-encryption-tests/default.nix b/pkgs/os-specific/linux/mem-encryption-tests/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra
> +    cp tsme-test.ko $out/lib/modules/${kernel.modDirVersion}/extra
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tests related to AMD Memory Encryption";

```suggestion
    description = "TSME Test Module/Driver (AMD Transparent Secure Memory Encryption)";
```
Wouldn't this be more descriptive and in line with other kernel modules?
