From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Tue, 23 Apr 2024 20:57:39 +0000
Message-ID: <306372.rc1576884719@nixpkgs.nixlore.dev>
In-Reply-To: <306372.patch.9a2258930a8f@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev> <306372.patch.9a2258930a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#discussion_r1576884719
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -34,6 +41,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/libexec $out/bin
>      cp -p $src/lib/* $out/libexec/
>      makeWrapper ${jdk}/bin/java $out/bin/moneydance \
> +      --set _JAVA_OPTIONS "${lib.optionalString antialiasFont "-Dswing.aatext=TRUE -Dawt.useSystemAAFontSettings=on"}" \

To keep all the JVM flags in one place, would it make sense to stick this up closer to line 30 where the main command line is constructed? Basically, something like:

```
finalJvmFlags = [
  "-client"
  ...
] ++ (lib.optionals antialiasFont [
  "-Dswing.aatext=TRUE"
  "-Dawt.useSystemAAFontSettings=on"
]) ++ jvmFlags ++ [ "Moneydance" ];
```
