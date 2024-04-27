From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 15:41:41 +0000
Message-ID: <307074.rc1581849142@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581849142
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.temp-throttle = {
> +      description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
> +      wantedBy = [ "basic.target" ];
> +      path = [
> +        pkgs.bash
> +      ];

No need to add `bash` to $PATH, as shebangs are already patched implicitly.

```console
$ nix-build . -A temp-throttle
/nix/store/08m1jb3cf781m1lk283dwbb60si0ajcr-temp-throttle-3.01
$ head -n1 ./result/bin/temp-throttle 
#!/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash
```
