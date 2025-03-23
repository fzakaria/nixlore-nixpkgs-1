From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager-qt: fix detecting inserted yubikey and mark as insecure
Date: Sun, 23 Mar 2025 09:49:11 +0000
Message-ID: <372205.rc2009063451@nixpkgs.nixlore.dev>
In-Reply-To: <372205.rc1928678008@nixpkgs.nixlore.dev>
References: <372205@nixpkgs.nixlore.dev> <372205.rc1928678008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372205#discussion_r2009063451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -85,6 +87,9 @@ mkDerivation rec {
>    meta = with lib; {
>      description = "Cross-platform application for configuring any YubiKey over all USB interfaces";
>      homepage = "https://developers.yubico.com/yubikey-manager-qt/";
> +    knownVulnerabilities = [
> +      "The YubiKey Manager is no longer under active development, install `yubioath-flutter` instead."

```suggestion
      "Yubico has announced the End of Life of YubiKey Manager QT. Upstream recommends yubioath-flutter to configure a YubiKey. yubikey-manager-qt will be dropped after NixOS 25.05."
```
