From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Thu, 20 Jun 2024 02:26:37 +0000
Message-ID: <299309.c2179697717@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2179697717
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * I am quite against writing the file content directly into the YAML file: secrets should not be put into the nix store as it is readable by everyone

@nicomem are you sure, that this is what would be happening? I'm under the impression, that the yaml file could be something like

```nix
writeText "oidc-jwks.yaml" ''
  identity_providers:
    oidc:
      jwks:
        - key: {{ secret "${oidcIssuerPrivateKeyFile}" | mindent 10 "|" | msquote }}
```

And that would be resolved by authelia at load time, as per https://www.authelia.com/reference/guides/templating/
No secret going to the store. Am I mistaken here?

>   * [Support Go templates in the YAML generator #319716](https://github.com/NixOS/nixpkgs/issues/319716) is the prerequisite to be able to set this secret securely from the module. From my understanding, the only secure workaround is to do something like what was said previously: [comment 1](https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2045898077), [comment 2](https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2108501250)

Isn't the yaml generation just a sort of DSL around `writeText`? What would https://github.com/NixOS/nixpkgs/issues/319716 change about what goes to the store?
