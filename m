From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remote-desktop-manager: init at 2023.3.1.4
Date: Thu, 29 Feb 2024 00:11:28 +0000
Message-ID: <277724.rc1506825289@nixpkgs.nixlore.dev>
In-Reply-To: <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
References: <277724@nixpkgs.nixlore.dev> <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277724#discussion_r1506825289
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remote-desktop-manager/default.nix b/pkgs/applications/networking/remote/remote-desktop-manager/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  version = "2023.3.1.4";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://cdn.devolutions.net/download/Linux/RDM/${version}/RemoteDesktopManager_${version}_amd64.deb";
> +    sha256 = "sha256-XTPDZP01j8PNmvMqynlRiaXOc0QX+ZSWtehQWc/X70Q=";

```suggestion
    url = "https://cdn.devolutions.net/download/Linux/RDM/${finalAttrs.version}/RemoteDesktopManager_${finalAttrs.version}_amd64.deb";
    hash = "sha256-XTPDZP01j8PNmvMqynlRiaXOc0QX+ZSWtehQWc/X70Q=";
```
