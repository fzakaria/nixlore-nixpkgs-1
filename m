From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Fri, 29 Mar 2024 14:06:57 +0000
Message-ID: <298042.rc1544554566@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1544554566
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
> @@ -1,19 +1,29 @@
> [...]
> +  brave = if hostPlatform.isAarch64
> +    then callPackage ./make-brave.nix { } rec {
> +      pname = "brave";
> +      version = "${latestVersion}";
> +      url = "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-browser_${latestVersion}_arm64.deb";
> +      hash = "${hash}";
> +      platform = "aarch64-linux";
> +    } else if hostPlatform.isx86_64 then callPackage /make-brave.nix { } rec {

```suggestion
    } else if hostPlatform.isx86_64 
      then callPackage /make-brave.nix { } {
```
