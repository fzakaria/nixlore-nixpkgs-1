From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: 1.11.3 -> 1.11.4
Date: Thu, 01 May 2025 20:38:08 +0000
Message-ID: <397429.c2845722306@nixpkgs.nixlore.dev>
In-Reply-To: <397429@nixpkgs.nixlore.dev>
References: <397429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397429#issuecomment-2845722306
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the update script for terraform-provider-aws. (or somehow related?)

related:
- https://github.com/golang/go/issues/72111
- https://github.com/conda-forge/terraform-feedstock/pull/194

```
$ ./update-provider aws
== terraform-providers.aws: updating from v5.90.0 to v5.97.0 ==
== terraform-providers.aws: calculating hash ==
$ nix build --extra-experimental-features nix-command --impure --no-link --expr '((import /home/tom/nixpkgs {}).terraform-providers.aws.src).overrideAttrs(_:{outputHash="";outputHashAlgo="sha256";})'
== terraform-providers.aws: calculating vendorHash ==
$ nix build --extra-experimental-features nix-command --impure --no-link --expr '((import /home/tom/nixpkgs {}).terraform-providers.aws.goModules).overrideAttrs(_:{outputHash="";outputHashAlgo="sha256";})'
Error: failed to find the hash from error messages
stdout:
stderr:
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/1nd2s6mjmd19n13vqjpn176j7cz1c16a-terraform-provider-aws-5.97.0-go-modules.drv
building '/nix/store/xzb6qbxpnbcim6b7hl9fr58yxg5y2zji-terraform-provider-aws-5.97.0-go-modules.drv' on 'ssh-ng://nixbld@fd7a:115c:a1e0::2b'...
copying 0 paths...
warning: AWS error uploading 'nix-cache-info': Access Denied
building '/nix/store/xzb6qbxpnbcim6b7hl9fr58yxg5y2zji-terraform-provider-aws-5.97.0-go-modules.drv'...
error: build of '/nix/store/xzb6qbxpnbcim6b7hl9fr58yxg5y2zji-terraform-provider-aws-5.97.0-go-modules.drv' on 'ssh-ng://nixbld@fd7a:115c:a1e0::2b' failed: builder for '/nix/store/xzb6qbxpnbcim6b7hl9fr58yxg5y2zji-terraform-provider-aws-5.97.0-go-modules.drv' failed with exit code 1;
       last 9 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fj4yins1ds905nc84ipnhj7n6bbi7imq-source-v5.97.0
       > source root is source-v5.97.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > go: error loading go.mod:
       > go.mod:7: unknown godebug "tlskyber"
       For full logs, run 'nix log /nix/store/xzb6qbxpnbcim6b7hl9fr58yxg5y2zji-terraform-provider-aws-5.97.0-go-modules.drv'.
error: builder for '/nix/store/xzb6qbxpnbcim6b7hl9fr58yxg5y2zji-terraform-provider-aws-5.97.0-go-modules.drv' failed with exit code 1
error:
```
