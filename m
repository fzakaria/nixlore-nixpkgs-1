From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Thu, 11 Jul 2024 15:26:57 +0000
Message-ID: <326334.rc1674223738@nixpkgs.nixlore.dev>
In-Reply-To: <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev> <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#discussion_r1674223738
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "A simple, modern, and secure encryption and signing tool that aims to be a better version of age and Minisign";
> +    homepage = "https://github.com/samuel-lucas6/Kryptor";
> +    changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ arthsmn ];
> +    mainProgram = "kryptor";
> +    platforms = platforms.all;

```suggestion
  meta = {
    changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
    description = "A simple, modern, and secure encryption and signing tool that aims to be a better version of age and Minisign";
    homepage = "https://github.com/samuel-lucas6/Kryptor";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ arthsmn ];
    mainProgram = "kryptor";
    platforms = lib.platforms.all;
```

A small nit using `with lib;` on `meta` is discouraged, as well as I sorted it alphabetically
