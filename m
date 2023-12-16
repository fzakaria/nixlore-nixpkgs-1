From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Sat, 16 Dec 2023 16:41:22 +0000
Message-ID: <267983.rc1428857437@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.80fa4731f9ce@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.80fa4731f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1428857437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
> @@ -39,9 +39,14 @@ in
> [...]
> -    '';
> +    systemd.tmpfiles.settings.amdgpu-pro = {
> +      "/run/amdgpu"."L+" =  {
> +        argument = "${package}/opt/amdgpu";
> +      };
> +      "/run/amdgpu-pro"."L+" =  {
> +        argument = "${package}/opt/amdgpu-pro";
> +      };

```suggestion
      "/run/amdgpu"."L+".argument = "${package}/opt/amdgpu";
      "/run/amdgpu-pro"."L+".argument = "${package}/opt/amdgpu-pro";
```
I am a bit confused why the normal tmpfiles.d syntax is not used 🤔
