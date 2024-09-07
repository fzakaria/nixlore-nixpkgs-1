From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-pidff: init at 0.0.8
Date: Sat, 07 Sep 2024 06:42:12 +0000
Message-ID: <334445.rc1747977521@nixpkgs.nixlore.dev>
In-Reply-To: <334445.patch.246c4d4fd95d@nixpkgs.nixlore.dev>
References: <334445@nixpkgs.nixlore.dev> <334445.patch.246c4d4fd95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334445#discussion_r1747977521
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/universal-pidff/default.nix b/pkgs/os-specific/linux/universal-pidff/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  makeFlags = [
> +    "KVERSION=${kernel.modDirVersion}"
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +  ];
> +  installTargets = [ "install" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
