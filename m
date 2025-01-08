From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: add update script; 0.30.0 -> 0.31.2
Date: Wed, 08 Jan 2025 13:20:47 +0000
Message-ID: <370167.rc1907173366@nixpkgs.nixlore.dev>
In-Reply-To: <370167.patch.653c1f69c373@nixpkgs.nixlore.dev>
References: <370167@nixpkgs.nixlore.dev> <370167.patch.653c1f69c373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370167#discussion_r1907173366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
> @@ -36,12 +35,15 @@ stdenv.mkDerivation {
> [...]
>    meta = {
>      description = "Tool for flexible, efficient parsing, interpreting, and editing of technical sequences in sequencing reads";
>      homepage = "https://github.com/pachterlab/splitcode";
>      license = lib.licenses.bsd2;
>      platforms = lib.platforms.all;
>      maintainers = with lib.maintainers; [ zimward ];
>      mainProgram = "splitcode";
> +    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;

```suggestion
    badPlatforms = [
      # Test hangs indefinitely for unclear reasons
      "aarch64-linux"
    ];
```
`badPlatforms` makes a clearer error message for the user.
