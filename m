From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager-qt: fix detecting inserted yubikey and mark as insecure
Date: Fri, 24 Jan 2025 13:27:44 +0000
Message-ID: <372205.rc1928678008@nixpkgs.nixlore.dev>
In-Reply-To: <372205.patch.7f4cb6e5cb1d@nixpkgs.nixlore.dev>
References: <372205@nixpkgs.nixlore.dev> <372205.patch.7f4cb6e5cb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372205#discussion_r1928678008
X-GitHub-Login: nicoonoclaste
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

Is the plan to remove `yubikey-manager-qt` from nixpkgs after 25.05?  If so, the message should be explicit about it.
