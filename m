From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security/acme: Cannot use CSR's for certificate acquisition
Date: Thu, 23 Jan 2025 21:28:41 +0000
Message-ID: <376229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376229
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The Acme configuration cannot be used with CSR's.
This restriction comes from the facts, that the lego acme client expects the `-d`/`--domain` and `-c`/`--csr` options to be exclusive to each other.
If both are included, the program will just fail to get any cert.
Because Nixos always includes `-d` in the lego args, one can never get a certificate with a csr. 

### Steps to reproduce

```nix
  security.acme.certs."example.com" = {
    extraLegoFlags = [ "--csr" "/path/to/example.csr" ];
  };
```

### Expected behaviour

It should be possible to get a cert using acme and csr's

### Screenshots

_No response_

### Relevant log output

```console
On start of acme-example.com.service

lego --accept-tos --path . -d example.com --email redacted --key-type ec256 --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --csr /path/to/example.csr run
2025/01/23 21:06:57 Please specify either --domains/-d or --csr/-c, but not both
Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
```

### Additional context

I want to use a CSR for Acme to manage 3 1 1 TLSA records better.
The upside to manually managing the csr is that rotating the private key become easier compared to just using `--reuse-key`.
when I want to rotate my key, I can just create a new csr and immediately insert the new tlsa records.
By the time a new certificate is requested the tlsa records have likely already updated (and it can be easily checked manually, if a new certificate is due anytime soon).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.65-rt47, NixOS, 24.11 (Vicuna), 24.11.20241230.3ffbbdb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/nj8ah8wp5sxbah6qmqarv8cg7yrg7f0b-source`


### Notify maintainers

@aanderse
@arianvp
@emily
@flokli
@m1cr0man
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376229
