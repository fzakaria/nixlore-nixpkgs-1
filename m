From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quran-companion: init at 1.3.2
Date: Tue, 28 Jan 2025 20:58:33 +0000
Message-ID: <369912.rc1932849980@nixpkgs.nixlore.dev>
In-Reply-To: <369912@nixpkgs.nixlore.dev>
References: <369912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369912#discussion_r1932849980
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quran-companion/package.nix b/pkgs/by-name/qu/quran-companion/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      translations
> +    '';
> +    homepage = "https://0xzer0x.github.io/projects/quran-companion/";
> +    changelog = "https://github.com/0xzer0x/quran-companion/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.free;
> +    mainProgram = "quran-companion";
> +    maintainers = with lib.maintainers; [ MostafaKhaled ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
Our Qt libraries currently do not cross-compile to Windows, so this package will not either.

LGTM otherwise
