From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: 7.6.2 -> 7.8.1; opencascade-occt_7_6: init at 7.6.2
Date: Mon, 06 May 2024 14:54:03 +0000
Message-ID: <309347.rc1591134456@nixpkgs.nixlore.dev>
In-Reply-To: <309347.patch.adc8a19f062c@nixpkgs.nixlore.dev>
References: <309347@nixpkgs.nixlore.dev> <309347.patch.adc8a19f062c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309347#discussion_r1591134456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
> @@ -1,20 +1,44 @@
> [...]
>    pname = "opencascade-occt";
> -  version = "7.6.2";
> +  version = "7.8.1";
>    commit = "V${builtins.replaceStrings ["."] ["_"] version}";
>  
>    src = fetchurl {
>      name = "occt-${commit}.tar.gz";
>      url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";

```suggestion

  src = let
    commit = "V${builtins.replaceStrings ["."] ["_"] version}";
  in fetchurl {
    name = "occt-${commit}.tar.gz";
    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
```
so that we do not inject it as an env. or maybe a level higher, not that important
