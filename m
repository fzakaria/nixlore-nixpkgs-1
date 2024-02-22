From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: init at 23.12.5
Date: Thu, 22 Feb 2024 19:23:54 +0000
Message-ID: <289271.rc1499801788@nixpkgs.nixlore.dev>
In-Reply-To: <289271.patch.3dd025b28c1f@nixpkgs.nixlore.dev>
References: <289271@nixpkgs.nixlore.dev> <289271.patch.3dd025b28c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289271#discussion_r1499801788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      hash = "sha256-WUJW38vQ7o5KEmCxhVnJ03/f5tPOTYcczrEcmt6NSCY=";
> +    };
> +    x86_64-darwin = {
> +      url = "https://github.com/hoppscotch/releases/releases/download/${release}/Hoppscotch_mac_x64.dmg";
> +      hash = "sha256-bQFD+9IoelinWYUndzbVvPNaRde6ACPvw9ifX9mYdno=";
> +    };
> +    x86_64-linux = {
> +      url = "https://github.com/hoppscotch/releases/releases/download/${release}/Hoppscotch_linux_x64.AppImage";

```suggestion
  src = fetchurl {
    aarch64-darwin = {
      url = "https://github.com/hoppscotch/releases/releases/download/${version}-1/Hoppscotch_mac_aarch64.dmg";
      hash = "sha256-WUJW38vQ7o5KEmCxhVnJ03/f5tPOTYcczrEcmt6NSCY=";
    };
    x86_64-darwin = {
      url = "https://github.com/hoppscotch/releases/releases/download/${version}-1/Hoppscotch_mac_x64.dmg";
      hash = "sha256-bQFD+9IoelinWYUndzbVvPNaRde6ACPvw9ifX9mYdno=";
    };
    x86_64-linux = {
      url = "https://github.com/hoppscotch/releases/releases/download/${version}-1/Hoppscotch_linux_x64.AppImage";
```
