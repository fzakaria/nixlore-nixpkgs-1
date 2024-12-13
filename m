From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 27.3.1 -> 27.4.0
Date: Fri, 13 Dec 2024 06:12:49 +0000
Message-ID: <364247.rc1883353062@nixpkgs.nixlore.dev>
In-Reply-To: <364247.patch.8befa2993450@nixpkgs.nixlore.dev>
References: <364247@nixpkgs.nixlore.dev> <364247.patch.8befa2993450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364247#discussion_r1883353062
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -45,6 +45,10 @@ rec {
>          hash = runcHash;
>        };
>  
> +      preBuild = ''
> +        substituteInPlace Makefile --replace-warn "/bin/bash" "${bash}/bin/bash"

```suggestion
        substituteInPlace Makefile --replace-warn "/bin/bash" "${lib.getExe bash}"
```
Nitpick
