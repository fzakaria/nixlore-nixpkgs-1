From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbfluxd: init at 1.0
Date: Mon, 03 Mar 2025 16:34:06 +0000
Message-ID: <386604.rc1977825151@nixpkgs.nixlore.dev>
In-Reply-To: <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
References: <386604@nixpkgs.nixlore.dev> <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386604#discussion_r1977825151
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbfluxd/package.nix b/pkgs/by-name/us/usbfluxd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/corellium/usbfluxd";
> +    description = "Redirects the standard usbmuxd socket to allow connections to local and remote usbmuxd instances so remote devices appear connected locally.";
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];
> +  };

Please remove `with lib` from meta, it is discouraged. And please add yourself as a maintainer for the package.

https://github.com/NixOS/nixpkgs/blob/c05c9f64192b284a87af6c1293ebc9ced99ff06d/maintainers/README.md?plain=1#L39-L41

```suggestion
  meta = {
    homepage = "https://github.com/corellium/usbfluxd";
    description = "Redirects the standard usbmuxd socket to allow connections to local and remote usbmuxd instances so remote devices appear connected locally.";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ /* add your maintainer entry here */ ];
  };
```
