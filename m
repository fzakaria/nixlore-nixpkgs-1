From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sat, 26 Oct 2024 10:17:49 +0000
Message-ID: <351062.rc1817768602@nixpkgs.nixlore.dev>
In-Reply-To: <351062.r2397140609@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.r2397140609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1817768602
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mem-encryption-tests/default.nix b/pkgs/os-specific/linux/mem-encryption-tests/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra
> +    cp tsme-test.ko $out/lib/modules/${kernel.modDirVersion}/extra
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tests related to AMD Memory Encryption";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
