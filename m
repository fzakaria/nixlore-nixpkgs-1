From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spytrap-adb: init at 0.3.3
Date: Wed, 11 Dec 2024 03:27:24 +0000
Message-ID: <362940.rc1879279428@nixpkgs.nixlore.dev>
In-Reply-To: <362940.patch.a9cbefabf37d@nixpkgs.nixlore.dev>
References: <362940@nixpkgs.nixlore.dev> <362940.patch.a9cbefabf37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362940#discussion_r1879279428
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spytrap-adb/package.nix b/pkgs/by-name/sp/spytrap-adb/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Test a phone for stalkerware using adb and usb debugging to scan for suspicious apps and configuration";
> +    homepage = "https://github.com/spytrap-org/spytrap-adb";
> +    changelog = "https://github.com/spytrap-org/spytrap-adb/releases/tag/v${version}";
> +    license = with licenses; [ gpl3Plus ];
> +    maintainers = with maintainers; [ kpcyrd ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Test a phone for stalkerware using adb and usb debugging to scan for suspicious apps and configuration";
    homepage = "https://github.com/spytrap-org/spytrap-adb";
    changelog = "https://github.com/spytrap-org/spytrap-adb/releases/tag/v${version}";
    license = with lib.licenses; [ gpl3Plus ];
    maintainers = with lib.maintainers; [ kpcyrd ];
    platforms = lib.platforms.all;
```
