From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeswitch: fix name and shell completion
Date: Fri, 09 Feb 2024 04:09:44 +0000
Message-ID: <286620.r1871625074@nixpkgs.nixlore.dev>
In-Reply-To: <286620@nixpkgs.nixlore.dev>
References: <286620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286620#pullrequestreview-1871625074
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff and ofborg LGTM.

Thank you, awesome work.

I have tested with two local kind clusters, worked like a charm.

My only nitpick is if we should add a note somewhere that, although kubeswitch docs specify to use "switch" we use "switcher" instead, see https://github.com/danielfoehrKn/kubeswitch/blob/88fa06f1c28aafe8050c3ca45ab26bf2499ac96d/docs/how_it_works.md?plain=1#L14.


```
nix-build -A kubeswitch
this derivation will be built:
  /nix/store/d6yf2ag8p7bxm2s3c0jf9y2d51c4n5mg-kubeswitch-0.8.1.drv
building '/nix/store/d6yf2ag8p7bxm2s3c0jf9y2d51c4n5mg-kubeswitch-0.8.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/ifkljhrm2v6avk6cwnlqrwh17xkg9a7w-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/main.go
buildPhase completed in 37 seconds
Running phase: checkPhase
?       command-line-arguments  [no test files]
checkPhase completed in 34 seconds
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9652g3n43l4r7n11gyhnvg6kkqqnbbqd-kubeswitch-0.8.1
shrinking /nix/store/9652g3n43l4r7n11gyhnvg6kkqqnbbqd-kubeswitch-0.8.1/bin/switcher
checking for references to /build/ in /nix/store/9652g3n43l4r7n11gyhnvg6kkqqnbbqd-kubeswitch-0.8.1...
patching script interpreter paths in /nix/store/9652g3n43l4r7n11gyhnvg6kkqqnbbqd-kubeswitch-0.8.1
stripping (with command strip and flags -S -p) in  /nix/store/9652g3n43l4r7n11gyhnvg6kkqqnbbqd-kubeswitch-0.8.1/bin
/nix/store/9652g3n43l4r7n11gyhnvg6kkqqnbbqd-kubeswitch-0.8.1
```

Built atop of 9b5d456802b2322b36b69dca65b04095877495ad, running with:

```
result/bin/switcher -h
The kubectx for operators.

Usage:
  switcher [flags]
  switcher [command]

Available Commands:
  alias                Create an alias for a context. Use ALIAS=CONTEXT_NAME
  clean                Cleans all temporary and cached kubeconfig files
  completion           generate completion script
  current-context      Show current-context
  delete-context       Delete context name provided as first argument
  exec                 Execute any command towards the matching contexts from the wildcard search
  gardener             gardener specific commands
  help                 Help about any command
  history              Switch to any previous tuple {context,namespace} from the history
  hooks                Run configured hooks
  init                 generate init and completion script
  list-contexts        List all available contexts
  namespace            Change the current namespace
  set-context          Switch to context name provided as first argument
  set-last-context     Switch to the last used context from the history
  set-previous-context Switch to the previous context from the history
  unset-context        Unset current-context
  unset-namespace      Unset the current namespace
  version              show switch version info

Flags:
      --config-path string         path on the local filesystem to the configuration file. (default "/home/bryan/.kube/switch-config.yaml")
  -c, --current                    show current context
  -d, --d                          delete desired context. Context name is required
      --debug                      show debug logs
  -h, --help                       help for switcher
      --kubeconfig-name string     only shows kubeconfig files with this name. Accepts wilcard arguments '*' and '?'. Defaults to 'config'. (default "config")
      --kubeconfig-path string     path to be recursively searched for kubeconfigs. Can be a file or a directory on the local filesystem or a path in Vault. (default "$HOME/.kube/config")
      --no-index                   stores do not read from index files. The index is refreshed.
      --show-preview               show preview of the selected kubeconfig. Possibly makes sense to disable when using vault as the kubeconfig store to prevent excessive requests against the API. (default true)
      --state-directory string     path to the local directory used for storing internal state. (default "/home/bryan/.kube/switch-state")
      --store string               the backing store to be searched for kubeconfig files. Can be either "filesystem" or "vault" (default "filesystem")
  -u, --unset                      unset current context
      --vault-api-address string   the API address of the Vault store. Overrides the default "vaultAPIAddress" field in the SwitchConfig. This flag is overridden by the environment variable "VAULT_ADDR".
  -v, --version                    version for switcher

Use "switcher [command] --help" for more information about a command.
```

Running from:

```
nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.1, channels(root): "nixos-23.05", nixpkgs: /etc/nix/channels/nixpkgs
```

![post1](https://github.com/NixOS/nixpkgs/assets/53131727/54a1b71b-3905-4fe9-b371-e71a52845a33)
![post2](https://github.com/NixOS/nixpkgs/assets/53131727/46306728-f542-474e-bcef-7b8e2b4c4851)

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
