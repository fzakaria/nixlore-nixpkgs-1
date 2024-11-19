From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:55:06 +0000
Message-ID: <355563.rc1848724450@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.3c7a73995de6@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.3c7a73995de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848724450
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymem/default.nix b/pkgs/development/python-modules/pymem/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = {
> +    description = "Python library to manipulate Windows processes";
> +    homepage = "https://github.com/srounet/Pymem";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pyrox0 ];
> +    # While this is a windows-only library, it being on linux systems is harmless and sometimes required.
> +    platforms = lib.platforms.windows ++ lib.platforms.linux;

```suggestion
    platforms = lib.intersectLists python.meta.platforms (lib.platforms.windows ++ lib.platforms.linux);
```
