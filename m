From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: init
Date: Fri, 05 Jan 2024 04:34:27 +0000
Message-ID: <278536.rc1442487851@nixpkgs.nixlore.dev>
In-Reply-To: <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
References: <278536@nixpkgs.nixlore.dev> <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278536#discussion_r1442487851
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -0,0 +1,115 @@
> [...]
> +let
> +  cfg = config.services.llama-cpp;
> +in {
> +
> +  options = {
> +
> +    services.llama-cpp = {
> +      enable = lib.mkEnableOption (lib.mdDoc "LLaMA C++ server");

`mdDoc` is no longer needed, so it could be removed.  The same for `mdDoc`s below.

```suggestion
      enable = lib.mkEnableOption "LLaMA C++ server";
```
