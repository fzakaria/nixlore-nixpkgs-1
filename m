From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed-vr: add support for darwin
Date: Fri, 15 Mar 2024 12:20:18 +0000
Message-ID: <290893.rc1526209814@nixpkgs.nixlore.dev>
In-Reply-To: <290893.rc1525402258@nixpkgs.nixlore.dev>
References: <290893@nixpkgs.nixlore.dev> <290893.rc1525402258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290893#discussion_r1526209814
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
> @@ -1,27 +1,44 @@
> [...]
> +    x86_64-linux = {
> +      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> +      hash = "sha256-vYk7WHGVOzrrep6vmA58ELa6aDsZFUw5D2StCYP0Ioc=";
> +    };
> +    aarch64-linux = {
> +      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> +      hash = "sha256-HuhoGG2aQ2NcbZlQfUmGUl0IvhXPO5uV7x4WKJRR7Ew=";
> +    };

How does one discover these without building?
Tried:
```
> curl https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage | shasum -a 256 -b | base64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  102M  100  102M    0     0  1894k      0  0:00:55  0:00:55 --:--:--  825k
MzMxZjE0OWQ1ZTFmNjUyNzliOGZkNmExZWI5ZDE5YWFjMmZmMTA4MjY5MzNhOGU1ZjJkNjI2NWM5
NjYyMjY5MCAqLQo=
❯ nix-prefetch-url https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage
path is '/nix/store/xs5pav2cagari4rvm2zwznxy09w3h7ii-Immersed-x86_64.AppImage'
1416cab5q9nnybjshcv9h88gzhma36fyp8fniydjfr8zbsfi87rk
```
