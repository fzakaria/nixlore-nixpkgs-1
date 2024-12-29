From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: 330 -> 331
Date: Sun, 29 Dec 2024 20:25:51 +0000
Message-ID: <368886.rc1899188563@nixpkgs.nixlore.dev>
In-Reply-To: <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
References: <368886@nixpkgs.nixlore.dev> <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368886#discussion_r1899188563
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -189,29 +174,31 @@ stdenv.mkDerivation rec {
>      substituteInPlace $out/share/polkit-1/actions/org.cockpit-project.cockpit-bridge.policy \
>        --replace-fail /usr $out
>  
> +    substituteInPlace $out/lib/systemd/*/* \
> +      --replace /bin /run/current-system/sw/bin

```suggestion
      --replace-fail /bin /run/current-system/sw/bin
```
