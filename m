From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Sat, 23 Nov 2024 10:20:17 +0000
Message-ID: <309096.rc1855166211@nixpkgs.nixlore.dev>
In-Reply-To: <309096.patch.45641b910784@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.patch.45641b910784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1855166211
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +      unfree
> +      gpl2Plus
> +    ];
> +    sourceProvenance = with sourceTypes; [
> +      binaryNativeCode
> +      fromSource
> +    ];
> +    maintainers = with maintainers; [ inexcode ];

Nit: `meta = with lib; {` is considered an anti-pattern.

```suggestion
  meta = {
    description = "Brother DCP-T310 printer driver";
    license = with lib.licenses; [
      unfree
      gpl2Plus
    ];
    sourceProvenance = with lib.sourceTypes; [
      binaryNativeCode
      fromSource
    ];
    maintainers = with lib.maintainers; [ inexcode ];
```
