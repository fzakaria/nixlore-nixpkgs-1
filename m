From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset-udev-rules: init at 0.1.0
Date: Fri, 01 Aug 2025 01:13:08 +0000
Message-ID: <370205.rc2246668004@nixpkgs.nixlore.dev>
In-Reply-To: <370205.patch.d7ee8580bf5c@nixpkgs.nixlore.dev>
References: <370205@nixpkgs.nixlore.dev> <370205.patch.d7ee8580bf5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370205#discussion_r2246668004
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vendor-reset-udev-rules/package.nix b/pkgs/by-name/ve/vendor-reset-udev-rules/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gnif/vendor-reset";
> +    description = "Rules to ensure vendor-reset is loaded and the reset_method for our devices is set to 'device_specific' for kernel 5.15+";
> +    platforms = platforms.linux;
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ vonixxx ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/gnif/vendor-reset";
    description = "Rules to ensure vendor-reset is loaded and the reset_method for our devices is set to 'device_specific' for kernel 5.15+";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ vonixxx ];
    platforms = lib.platforms.linux;
  };
```
