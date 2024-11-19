From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:56:19 +0000
Message-ID: <355563.rc1848726236@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.c275db4a2eae@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.c275db4a2eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848726236
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
> @@ -3,26 +3,29 @@
> [...]
> -    sha256 = "02jqwdfj5zpag4c5nf0707qmwk7sqm98yfgrd19rq6pi58zgl74f";
> +    inherit pname version format;
> +    hash = "sha256-56VjdECnEIrBG1m1oA7F2rbDGH7mucBR2LZpIRnYSnU=";
>    };
>  
> -  patches = [ ./pure-version.patch ];
> -
>    buildInputs = [ protobuf ];

```suggestion
  nativeBuildInputs = [
    setuptoolsBuildHook
    pypaInstallHook
  ];

  buildInputs = [ protobuf ];
```
