From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: 330 -> 331
Date: Sun, 29 Dec 2024 20:26:31 +0000
Message-ID: <368886.rc1899188685@nixpkgs.nixlore.dev>
In-Reply-To: <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
References: <368886@nixpkgs.nixlore.dev> <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368886#discussion_r1899188685
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -189,29 +174,31 @@ stdenv.mkDerivation rec {
> [...]
>    checkInputs = [
>      bashInteractive
>      cacert
>      dbus
>      glib-networking
>      openssh
> -    python3Packages.pytest
> +    python3Packages.pytestCheckHook

```suggestion
    python3Packages.pytestCheckHook
```
Usually, this goes in `nativeBuildInputs`, but I'm not sure how it works when used in `mkDerivation`.
