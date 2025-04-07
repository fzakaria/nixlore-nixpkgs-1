From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: defaults are mostly ignored
Date: Mon, 07 Apr 2025 23:47:44 +0000
Message-ID: <396949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396949
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

If `defaults.dnsProvider` is set and tokens are provided correctly, acme does still try to get the certificates via http. This is "hardcoded" during evaluation of the config.

### Steps to reproduce

Use this config (used with a flake in my case):

```nix
{config, ...}: {
  security.acme = {
    acceptTerms = true;
    defaults = {
      server = "https://acme-staging-v02.api.letsencrypt.org/directory";
      keyType = "ec384";
      email = "admin@example.de";
      dnsProvider = "cloudflare";
      dnsResolver = "1.1.1.1:53";
      group = "nginx";
      enableDebugLogs = true;
    };
    
    certs."example.de" = {
      extraDomainNames = ["*.example.de"];
      credentialFiles = {
        "CF_DNS_API_TOKEN_FILE" = config.sops.secrets."acme/cloudflare_token".path;
      };
    };
  };

  sops = {
    secrets."acme/cloudflare_token".sopsFile = ./secrets.yml;
  };
}

```

Even though it is setup correctly, it will still generate the wrong script during evaluation.

Check after evaluation in the nix store:
`cat /nix/store/HASH-unit-script-acme-example.de-start/bin/acme-example.de-start`
The call to "lego" is issued with `-http` as parameter, which is wrong.

### Expected behaviour

The acme module should respect the `dnsProvider` and generate the script accordingly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This issue can be "fixed", by doing two things:
```nix
{config, ...}: {
  security.acme = {
    acceptTerms = true;
    
    certs."example.de" = {
      extraDomainNames = ["*.example.de"];
      server = "https://acme-staging-v02.api.letsencrypt.org/directory";
      keyType = "ec384";
      email = "admin@example.de";
      dnsProvider = "cloudflare";
      dnsResolver = "1.1.1.1:53";
      group = "nginx";
      webroot = null;
      enableDebugLogs = true;
      credentialFiles = {
        "CF_DNS_API_TOKEN_FILE" = config.sops.secrets."acme/cloudflare_token".path;
      };
    };
  };

  sops = {
    secrets."acme/cloudflare_token".sopsFile = ./secrets.yml;
  };
}

```

1.: Put the stuff into the configuration of the domain, not in `defaults`
2.: `webroot = null;` is important.

If both is done, everything works.

If 2 is left out, evaluation will generate an error:
```
       error:
       Failed assertions:
       - Exactly one of the options
       `security.acme.certs.example.de.dnsProvider`,
       `security.acme.certs.example.de.webroot`,
       `security.acme.certs.example.de.listenHTTP` and
       `security.acme.certs.example.de.s3Bucket`
       is required.
       Current values: {
         dnsProvider = "cloudflare";
         listenHTTP = null;
         s3Bucket = null;
         webroot = "/var/lib/acme/acme-challenge";
       }.
```

However, `webroot` should be `null` per default if not set...

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.20250405.7819a0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/v79jbgwmxgiy8m01rhmj4yzn5y507z2c-source`


### Notify maintainers

@aanderse 
@arianvp
@flokli 
@m1cr0man 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396949
