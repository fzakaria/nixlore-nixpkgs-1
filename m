From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad: 2023.5 -> 2023.6
Date: Thu, 28 Dec 2023 08:49:32 +0000
Message-ID: <277268.rc1437485064@nixpkgs.nixlore.dev>
In-Reply-To: <277268.patch.81928de5effa@nixpkgs.nixlore.dev>
References: <277268@nixpkgs.nixlore.dev> <277268.patch.81928de5effa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277268#discussion_r1437485064
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/libwg.nix b/pkgs/applications/networking/mullvad/libwg.nix
> @@ -21,13 +22,23 @@ buildGoModule {
> [...]
>    ldflags = [ "-s" "-w" "-buildmode=c-archive" ];
>  
> +  patches = [
> +   # build broken without wintun reference
> +   # https://github.com/mullvad/mullvadvpn-app/pull/5621
> +   (fetchpatch {
> +     url = "https://github.com/mullvad/mullvadvpn-app/commit/5dff68ac9c8ec26f1a39a7f44e3b684bb0833bf1.patch";
> +     sha256 = "sha256-bUcDVmrrDblK7OJvHqf627vzVwmmvO2EL+sioAnZGbk=";

```suggestion
     hash = "sha256-bUcDVmrrDblK7OJvHqf627vzVwmmvO2EL+sioAnZGbk=";
```
