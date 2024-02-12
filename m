From: "itwasonlyabug" <itwasonlyabug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [ACME] [Cloudflare] Non-descriptive error if `security.acme.defaults.email` or `security.acme.certs.<name>.email` is not set
Date: Mon, 12 Feb 2024 12:56:37 +0000
Message-ID: <288285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288285
X-GitHub-Login: itwasonlyabug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Configuring ACME with Cloudflare as the DNS provider, results in a failing nixos build. The requirement to have an email is not listed anywhere in the documentation and the actual error is terse and does not point you to the cause.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable ACME with the following configuration:
```nix
  security.acme = {
    acceptTerms = true;
    defaults = {
      # Allow nginx to read the certificates
      group = "nginx";

      dnsProvider = "cloudflare";
      dnsResolver = "1.1.1.1:53";
      credentialFiles = {
        "CF_DNS_API_TOKEN_FILE" = "<REDACTED>";
      };
      dnsPropagationCheck = true;
    };

    certs."example.com" = {
      extraDomainNames = [ "*.example.com" ];
    };
  };
```
2. `nixos-rebuild test`
3. The build fails with:
```nix
nixos-rebuild test
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/nfvszvhk7562himiyaghm6byqrqlx0bz-nixos-23.11/nixos/lib/attrsets.nix:922:11:

          921|         || pred here (elemAt values 1) (head values) then
          922|           head values
             |           ^
          923|         else

       … while evaluating the attribute 'value'

         at /nix/store/nfvszvhk7562himiyaghm6byqrqlx0bz-nixos-23.11/nixos/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot coerce null to a string
````

### Expected behavior
The service should either:
* A) build successfully if an email is truly not required
* B) present an error message describing which setting is required but missing.

Adding the email option to either the defaults or a specific cert resolves the issue.

### Additional context
Running NixOS on bare-metal, upgraded to 23.11 from 21.11.
Last successful `nixos-rebuild switch` is from today, before the ACME changes.

### Notify maintainers
@aanderse
@andrew-d
@arianvp
@emily
@flokli
@m1cr0man

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```nix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4166.20f65b86b648`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-22.05-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288285
