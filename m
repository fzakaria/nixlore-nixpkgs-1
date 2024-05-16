From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Thu, 16 May 2024 15:32:04 +0000
Message-ID: <300682.rc1603607872@nixpkgs.nixlore.dev>
In-Reply-To: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev> <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#discussion_r1603607872
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
> +    cp hid-fanatec.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/292468
