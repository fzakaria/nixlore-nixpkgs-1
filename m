From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: make jbang able to see itself
Date: Tue, 18 Jun 2024 06:02:32 +0000
Message-ID: <320698.rc1643860856@nixpkgs.nixlore.dev>
In-Reply-To: <320698.patch.68942a074faf@nixpkgs.nixlore.dev>
References: <320698@nixpkgs.nixlore.dev> <320698.patch.68942a074faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320698#discussion_r1643860856
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jbang/default.nix b/pkgs/development/tools/jbang/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      cp -r . $out
>      wrapProgram $out/bin/jbang \
>        --set JAVA_HOME ${jdk} \
> -      --set PATH ${lib.makeBinPath [ coreutils jdk curl ]}
> +      --set PATH ${lib.makeBinPath [ jbang coreutils jdk curl ]}

```suggestion
      --set PATH ${lib.makeBinPath [ (placeholder "out") coreutils jdk curl ]}
```
