From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Thu, 23 Apr 2026 15:53:41 +0000
Message-ID: <370444.c4305870457@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4305870457
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to find someone else has a solution for automatically generating secrets instead of manual management of them :D
I would like if something like this is exposed in nixpkgs, it is not too primitive for its purpose, for example it should have basic support for asymmetric keys, where the public part is also available for use in nix, for example it should be possible to generate wireguard keypair on one machine, and use its public key on the other machine

I'll share my own solution here, maybe it will inspire something:

> I agree with Kiara's flags. One of the unresolved core issues is that the system introduces an impure evaluation feedback loop: evaluate → generate → filesystem state → evaluate. This creates subtle correctness problems that we haven't formally solved in Clan yet. The current Clan implementation works because of strict (unbespoke) conventions, not because the underlying model is provably correct.

In https://github.com/deltarocks/fleet, I have implemented this system by using nix plugin for custom __fleetEnsureHostSecret builtin https://github.com/deltarocks/fleet/blob/70a291cdfed0afb1b39a8cd7f1f1203f07747d10/crates/fleet-base/src/primops.rs#L233 https://github.com/deltarocks/fleet/blob/70a291cdfed0afb1b39a8cd7f1f1203f07747d10/modules/nixos/secrets.nix#L78-L128

For the secret like this:
```nix
secrets.gitlab-initial-root = {
  generator = fleetLib.mkPassword { };
};
services.gitlab = {
  enable = true;
  initialRootPasswordFile = config.secrets.gitlab-initial-root.secret.path;
};
```

During the secret attribute evaluation (when nix code accesses `config.secrets.gitlab-initial-root`), it first checks if the secret is stored in state file (github version only supports disk storage of secrets, but I also have version that stores state in any terraform-compatible store), it is not expired, and some other checks, if it is - then returns it directly, otherwise it generates it and stores in the state file

https://github.com/deltarocks/fleet/blob/70a291cdfed0afb1b39a8cd7f1f1203f07747d10/modules/secrets.nix#L101-L145
```nix
let
    /**
      Generate a random secret password, 32 ascii characters by default

      Options:
        size: generated password length in ascii characters (bytes).
        noSymbols: by default, character set includes various special characters ($ , ! + * : ~), and might
                   not be accepted in some contexts, this option switches charset to just [A-Za-z0-9].

      Output:
        Resulting secret has only part: secret, which contains encrypted password.
    */
    mkPassword =
      {
        size ? 32,
      }:
      (
        {
          coreutils,
          mkSecretGenerator,
        }:
        mkSecretGenerator {
          script = ''
            mkdir $out
            gh generate password -o $out/secret --size ${toString size}
          '';
          parts.secret.encrypted = true;
        }
      );
    mkAskPass =
      {
        prompt ? "Secret value",
        part ? "secret",
      }:
      (
        {
          kdePackages,
          mkImpureSecretGenerator,
        }:
        mkImpureSecretGenerator {
          script = ''
            mkdir $out
            ${kdePackages.kdialog}/bin/kdialog --inputbox "${prompt}" | gh private -o $out/${part}
          '';

          parts.${part}.encrypted = true;
        }
      );
    /**
      Generate a random RSA keypair

      Options:
        size: RSA key size, 4096 by default

      Output:
        Resulting secret has two parts: public and secret, where the secret part is encrypted.
        Both parts are PEM encoded.
    */
    mkRsa =
      {
        size ? 4096,
      }:
      (
        {
          openssl,
          mkSecretGenerator,
        }:
        mkSecretGenerator {
          script = ''
            mkdir $out

            ${openssl}/bin/openssl genrsa -out rsa_private.key ${toString size}
            ${openssl}/bin/openssl rsa -in rsa_private.key -pubout -out rsa_public.key

            cat rsa_private.key | gh private -o $out/secret
            cat rsa_public.key | gh public -o $out/public
          '';

          # encrypted secrets are only available by target host path (`config.secrets.name.secret.path`) at runtime
          parts.secret.encrypted = true;
          # not encrypted secrets can be used in nix code directly (`config.secrets.name.public.data`), and stored in nix store (`config.secrets.secret.public.file`)
          parts.public.encrypted = false;
        }
      );
in ""
```

I believe it is most sane way to avoid this feedback loop, despite one of the most complicated.

Do not look at the documentation on website for now, the website is only up for 2 days, and I haven't written it here yet, website only contains couple of partially llm-generated stubs, I was just testing how well I can integrate asciidoc with tree-sitter for now

Instead I have written full wireguard mesh example here:
https://gist.github.com/CertainLach/3046b7af58735c035c86de36441c634a
