From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: fix bash path
Date: Sat, 20 Apr 2024 12:03:17 +0000
Message-ID: <305503.rc1573262954@nixpkgs.nixlore.dev>
In-Reply-To: <305503.patch.ed44887f9ebe@nixpkgs.nixlore.dev>
References: <305503@nixpkgs.nixlore.dev> <305503.patch.ed44887f9ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305503#discussion_r1573262954
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -110,6 +111,13 @@ stdenv.mkDerivation rec {
>      cuda_cudart
>    ]);
>  
> +  postPatch = ''
> +    substituteInPlace \
> +      core/dplugins/bqm/custom/userscript/userscript.cpp \
> +      core/utilities/import/backend/cameracontroller.cpp \
> +      --replace-fail \"/bin/bash\" \"${lib.getExe bash}\"

```suggestion
      --replace-fail "/bin/bash" "${lib.getExe bash}"
```
