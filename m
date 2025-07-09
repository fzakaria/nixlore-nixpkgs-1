From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 17:19:30 +0000
Message-ID: <423777.rc2195558130@nixpkgs.nixlore.dev>
In-Reply-To: <423777.patch.595cb99453e9@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.patch.595cb99453e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195558130
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrdet/default.nix b/pkgs/development/python-modules/qrdet/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "QR detector library based on YOLOv8";
> +    homepage = "https://github.com/Eric-Canas/qrdet";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nova ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "QR detector library based on YOLOv8";
    homepage = "https://github.com/Eric-Canas/qrdet";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nova ];
    platforms = lib.platforms.all;
  };
```
and the same for the other two
