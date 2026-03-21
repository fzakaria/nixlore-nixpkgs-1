From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document pulumi ecosystem/improve the reproducibility of setup
Date: Sat, 21 Mar 2026 14:12:55 +0000
Message-ID: <376137.c4103420379@nixpkgs.nixlore.dev>
In-Reply-To: <376137@nixpkgs.nixlore.dev>
References: <376137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376137#issuecomment-4103420379
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto !

I've had similar issues and would very much like to work towards more accessible and reproducible Pulumi setups with nix(pkgs)

For what it's worth, I have had some success using flake-managed Pulumi plugins and providers, leaving (as far as I know? 😅) nothing fetched by Pulumi itself, albeit using the Python SDK.  Part of that, was configuring Pulumi not to use `pip` (in `Pulumi.yaml`) and bringing in a Python environment with the plugins' associated Python packages.  (Snippets below)

The main issue I am currently facing, is figuring out how to use [`pulumi-terraform-bridge`](https://github.com/pulumi/pulumi-terraform-bridge) with the Terraform modules already in nixpkgs.  Input on that would be very much appreciated  ^^

I'm not sure it's possible to configure Pulumi not to use a JS package manager, as it [apparently](https://www.pulumi.com/docs/iac/languages-sdks/javascript/#package-managers) detects what to use based on the presence of a lockfile, and defaults to `npm`.

---

```yaml
# Pulumi.yaml
# ...
runtime:
  name: python
  options: {}
```
```nix
# flake.nix
{
   # ...
    devShells.default = let
      pulumiSDKs = with pkgs.pulumi.pkgs; [
        pulumiverse-talos
        pulumi-kubernetes
      ];
    in pkgs.mkShellNoCC {
      buildInputs = with pkgs; [
        # HACK: this assumes pulumi uses pkgs.python3, and that `pulumiSDKs` used `pulumi.pkgs`
        (pulumi.withPackages (pu: [ pu.pulumi-python ] ++ pulumiSDKs))
        (python3.withPackages (py: map (drv: drv.sdks.python) pulumiSDKs))
      ];
    };
}
```
