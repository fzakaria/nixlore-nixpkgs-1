From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpar: init at 0.5
Date: Sat, 26 Oct 2024 10:06:47 +0000
Message-ID: <351259.rc1817761649@nixpkgs.nixlore.dev>
In-Reply-To: <351259.patch.4b00d53b593d@nixpkgs.nixlore.dev>
References: <351259@nixpkgs.nixlore.dev> <351259.patch.4b00d53b593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351259#discussion_r1817761649
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpar/package.nix b/pkgs/by-name/xp/xpar/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    configureFlags = [
> +      "--disable-arch-native"
> +      "--enable-lto"
> +    ] ++ lib.optional stdenv.hostPlatform.isx86_64 "--enable-x86-64"
> +      ++ lib.optional stdenv.hostPlatform.isAarch64 "--enable-aarch64";
> +
> +    meta = {
> +      description = "An error/erasure code system guarding data integrity.";

```suggestion
      description = "Error/erasure code system guarding data integrity";
```
