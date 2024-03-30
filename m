From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sat, 30 Mar 2024 15:19:08 +0000
Message-ID: <298042.rc1545433091@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1545433091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
> @@ -1,5 +1,38 @@
> [...]
> +    then callPackage ./make-brave.nix { } {
> +      pname = "brave";
> +      version = "${latestVersionAarch64}";
> +      url = "https://github.com/brave/brave-browser/releases/download/v${latestVersionAarch64}/brave-browser_${latestVersionAarch64}_arm64.deb";
> +      hash = "${hashAarch64}";
> +      platform = "aarch64-linux";
> +    } else if hostPlatform.isx86_64
> +      then callPackage /make-brave.nix { } {

I was going crazy on this "where is that make-brave OfBorg is complaining?"

```suggestion
      then callPackage ./make-brave.nix { } {
```
