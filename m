From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Thu, 07 Mar 2024 11:19:32 +0000
Message-ID: <293058.rc1515992622@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515992622
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +let
> +  cfg = config.services.wivrn;
> +in
> +{
> +  options = {
> +    services.wivrn = {
> +      enable = mkEnableOption (lib.mdDoc "WiVRn, an OpenXR streaming application.");

```suggestion
      enable = mkEnableOption "WiVRn, an OpenXR streaming application";
```

`mdDoc` is a no-op, and `mkEnableOption` arg shouldn't have trailing period
