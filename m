From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Tue, 08 Apr 2025 06:07:10 +0000
Message-ID: <396177.rc2032451502@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2032400740@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2032400740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2032451502
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,119 @@
> [...]
> +      text = ''
> +        install -d -m0755 /var/lib/selinux
> +        cmd="${lib.getExe' pkgs.policycoreutils "semodule"} -s ${cfg.type} -i ${cfg.policy}/*.pp"
> +        skipSELinuxActivation=0
> +
> +        if [ -e /var/lib/selinux/activate-check ]; then
> +          if [ "$(cat /var/lib/selinux/activate-check)" == "$cmd" ]; then
> +            skipSELinuxActivation=1

Have you looked into:

```
   --refresh
              Like --build, but reuses existing linked policy if no
              changes to module files are detected (by comparing with
              checksum from the last transaction).  One can use this
              instead of -B to ensure that any changes to the module
              store done by an external tool (e.g. a package manager) are
              applied, while automatically skipping the module re-linking
              if there are no module changes.
```
