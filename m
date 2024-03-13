From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {edencommon,fb303,fbthrift,fizz,folly,mvfst,wangle,watchman}: 2024.01.22.00 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 22:13:43 +0000
Message-ID: <295662.rc1523974518@nixpkgs.nixlore.dev>
In-Reply-To: <295662.patch.722f0b055466@nixpkgs.nixlore.dev>
References: <295662@nixpkgs.nixlore.dev> <295662.patch.722f0b055466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295662#discussion_r1523974518
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -26,13 +26,13 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
let
  stdenv' = if stdenv.isDarwin && stdenv.isx86_64
    then stdenv.override (oldStdenv: {
      buildPlatform = oldStdenv.buildPlatform // { darwinMinVersion = "10.13"; };
      targetPlatform = oldStdenv.targetPlatform // { darwinMinVersion = "10.13"; };
      hostPlatform = oldStdenv.hostPlatform // { darwinMinVersion = "10.13"; };
    })
    else stdenv;
in stdenv'.mkDerivation rec {
```

This gem from @reckenrode in #253031 appears to address my build failure.
