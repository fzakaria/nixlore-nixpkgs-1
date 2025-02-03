From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: 8.0.4 -> 8.0.6
Date: Mon, 03 Feb 2025 08:13:18 +0000
Message-ID: <377915.rc1938949618@nixpkgs.nixlore.dev>
In-Reply-To: <377915.patch.acbf220e6f65@nixpkgs.nixlore.dev>
References: <377915@nixpkgs.nixlore.dev> <377915.patch.acbf220e6f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377915#discussion_r1938949618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -80,16 +82,26 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = [ fontconfig ];
>  
> -  meta = with lib; {
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

```suggestion
  ];
  versionCheckProgram = "${placeholder "out"}/bin/juceaid";
```
