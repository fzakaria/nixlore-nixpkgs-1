From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-piper: allow w+x for onnxruntime
Date: Sat, 26 Apr 2025 19:54:04 +0000
Message-ID: <402111.rc2061571707@nixpkgs.nixlore.dev>
In-Reply-To: <402111.patch.61d4dd8da1f8@nixpkgs.nixlore.dev>
References: <402111@nixpkgs.nixlore.dev> <402111.patch.61d4dd8da1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402111#discussion_r2061571707
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
> @@ -164,7 +164,7 @@ in
>              DeviceAllow = "";
>              DevicePolicy = "closed";
>              LockPersonality = true;
> -            MemoryDenyWriteExecute = true;
> +            MemoryDenyWriteExecute = false; # if true: /nix/.../piper: error while loading shared libraries: libonnxruntime.so.1: cannot enable executable stack as shared object requires: Permission denied

```suggestion
            MemoryDenyWriteExecute = false; # required for onnxruntime
```
