From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix blender wrapper mainProgram
Date: Tue, 21 Nov 2023 07:28:36 +0000
Message-ID: <268003.rc1400127501@nixpkgs.nixlore.dev>
In-Reply-To: <268003.rc1400107058@nixpkgs.nixlore.dev>
References: <268003@nixpkgs.nixlore.dev> <268003.rc1400107058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268003#discussion_r1400127501
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -8,7 +8,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = blender.pname + "-wrapped";
>    src = blender;
>  
> -  inherit (blender) version meta;
> +  inherit (blender) version;
> +  meta = blender.meta // { mainProgram = pname; };

it doesnt evaluate

```
blender.withPackages (p: [])
```

```

       at /home/kirillvr/.cache/nixpkgs-review/pr-268003/nixpkgs/pkgs/applications/misc/blender/wrapper.nix:12:42:

           11|   inherit (blender) version;
           12|   meta = blender.meta // { mainProgram = pname; };
             |                                          ^
           13|
```
