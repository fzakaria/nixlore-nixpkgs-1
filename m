From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Mon, 19 Feb 2024 15:22:50 +0000
Message-ID: <273241.rc1494714258@nixpkgs.nixlore.dev>
In-Reply-To: <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev> <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#discussion_r1494714258
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +  options.virtualisation.sysbox = {
> +    enable =
> +      mkOption {
> +        type = types.bool;
> +        default = false;
> +        description =
> +          lib.mdDoc ''
> +            This option enables sysbox

Would be nice to be a little bit more precise what this does =). 
e.g. 

```suggestion
            Enables the container runtime `sysbox-runc` from `nestybox`. 
            Starts a `sysbox-mgr` manager service and makes the runtime available 
            for `docker` to be used in `docker run --runtime=sysbox-runc ...`.
```
