From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: add online passthru.tests.biber-compatibility
Date: Wed, 03 Jan 2024 14:34:25 +0000
Message-ID: <278410.rc1440523222@nixpkgs.nixlore.dev>
In-Reply-To: <278410.patch.58627fadbad2@nixpkgs.nixlore.dev>
References: <278410@nixpkgs.nixlore.dev> <278410.patch.58627fadbad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278410#discussion_r1440523222
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/tests.nix b/pkgs/tools/typesetting/tectonic/tests.nix
> @@ -0,0 +1,88 @@
> [...]
> +      inherit (emptyFile)
> +        outputHashAlgo
> +        outputHashMode
> +        outputHash
> +        ;
> +      preferLocalBuild = true;
> +      allowSubstitutes = false;
> +      inherit buildInputs;

This looks righter to me:

```suggestion
      inherit nativeBuildInputs;
```
