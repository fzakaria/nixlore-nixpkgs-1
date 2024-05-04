From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: mark packages using librusty_v8 as binaryNativeCode
Date: Sat, 04 May 2024 03:21:21 +0000
Message-ID: <308949.rc1589867610@nixpkgs.nixlore.dev>
In-Reply-To: <308949.patch.5e9508802dd7@nixpkgs.nixlore.dev>
References: <308949@nixpkgs.nixlore.dev> <308949.patch.5e9508802dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308949#discussion_r1589867610
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
> @@ -158,6 +158,10 @@ rustPlatform.buildRustPackage {
>      description = "Open-source developer platform to turn scripts into workflows and UIs";
>      homepage = "https://windmill.dev";
>      license = lib.licenses.agpl3Only;
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryNativeCode

Given your line of reasoning:

```suggestion
      binaryNativeCode # librusty_v8
```
