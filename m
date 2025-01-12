From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 12 Jan 2025 14:05:04 +0000
Message-ID: <370444.rc1912459366@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1912459366
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,195 @@
> [...]
> +        A set of generators that can be used to generate files.
> +        Generators are scripts that produce files based on the values of other generators and user input.
> +        Each generator is expected to produce a set of files under a directory.
> +      '';
> +      default = { };
> +      type = lib.types.attrsOf (
> +        lib.types.submodule (generator: {
> +          options = {

I would like to propose an additional option for each generator called `backend`, which is just an empty submodule by default and can be extended by the used backend similar to how you designed the fileModule:

```nix
backend = lib.mkOption {
  type = lib.types.submodule {
    imports = [
      config.vars.settings.backendModule
    ];
  };
  default = {};
  description = ''
    Additional options for the backend in use.
  '';
};
```

This would allow the specific backend implementation to expose additional options for each generator, allowing users who opt-in to a specific backend to use additional features of that generator:
- One example would be a generator which can both generate secrets before deploying a machine in the repository as well as on the machine to have selected vars be generated on the machine (e.g. dhparams, temporary keys, ...).
- Another example is specifying an owner/group for the generated secrets, in case they are stored in the repository (as with sops-nix/agenix) so the backend knows which key to use to encrypt a generated secret when there are multiple administrators involved in writing a single configuration.
