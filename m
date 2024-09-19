From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 17:22:14 +0000
Message-ID: <343038.rc1767317679@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1767317679
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Kernel modules for MSI Embedded controller";
> +    homepage = "https://github.com/m1dugh/msi-ec";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.m1dugh ];
> +    platforms = platforms.linux;
> +    broken = kernel.kernelOlder "6.2";
> +  };

```suggestion
  meta = {
    description = "Kernel modules for MSI Embedded controller";
    homepage = "https://github.com/m1dugh/msi-ec";
    license = lib.licenses.gpl2;
    maintainers = [ lib.maintainers.m1dugh ];
    platforms = lib.platforms.linux;
    broken = lib.kernel.kernelOlder "6.2";
  };
```

Nested `with lib;` is discouraged. You might want to be more explicit.
