From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron*: mark older versions as EOL
Date: Wed, 12 Jun 2024 13:37:16 +0000
Message-ID: <319252.rc1636481594@nixpkgs.nixlore.dev>
In-Reply-To: <319252.patch.789263837921@nixpkgs.nixlore.dev>
References: <319252@nixpkgs.nixlore.dev> <319252.patch.789263837921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319252#discussion_r1636481594
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -234,6 +234,7 @@ in (chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
>    meta = with lib; {
>      description = "Cross platform desktop application shell";
>      homepage = "https://github.com/electron/electron";
> +    knownVulnerabilities = optional (versionOlder info.version "29") "Electron version ${version} is EOL";

Don't we usually remove the EOL `electron-source` versions and mark the binary `electron_*-bin` version EOL?
Not both?

See #295672 (c45702dfc951818ae096aafc34b0eea990bc9a36 and 1f9c426744ca908110a8ab392352c843ca07a7c3).
