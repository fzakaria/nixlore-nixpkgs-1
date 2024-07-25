From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Thu, 25 Jul 2024 01:31:02 +0000
Message-ID: <329764.rc1690672196@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1690664341@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1690664341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1690672196
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sonar-scanner-cli/default.nix b/pkgs/tools/security/sonar-scanner-cli/default.nix
> @@ -1,47 +1,41 @@
> -{ stdenv, lib, fetchurl, unzip, jre }:
> +{ lib, fetchFromGitHub, jre, maven, unzip }:

Looks like I should use `wrapProgram` for this.

```shell
wrapProgram $out/bin/sonar-scanner \
  --prefix PATH : ${lib.makeBinPath [ coreutils jre which ]} \
  --set JAVA_HOME ${jre}

wrapProgram $out/bin/sonar-scanner-debug \
  --prefix PATH : ${lib.makeBinPath [ coreutils ]}
```
