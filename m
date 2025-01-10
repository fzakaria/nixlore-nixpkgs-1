From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clamav: configurable multiscan
Date: Fri, 10 Jan 2025 10:02:31 +0000
Message-ID: <352809.rc1910131947@nixpkgs.nixlore.dev>
In-Reply-To: <352809.patch.4e9814c19925@nixpkgs.nixlore.dev>
References: <352809@nixpkgs.nixlore.dev> <352809.patch.4e9814c19925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352809#discussion_r1910131947
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
> @@ -120,6 +120,16 @@ in
>              The default includes everything I could think of that is valid for nixos. Feel free to contribute a PR to add to the default if you see something missing.
>            '';
>          };
> +
> +        multiscan = mkOption {
> +          type = types.bool;

```suggestion
        multiscan = lib.mkOption {
          type = lib.types.bool;
```
Seems someone removed the global `with lib;` in this file.
