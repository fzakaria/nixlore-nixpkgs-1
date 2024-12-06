From: "EricAtORS" <EricAtORS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neo4j listen address and advertised address should be configurable separately
Date: Fri, 06 Dec 2024 06:18:12 +0000
Message-ID: <362317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362317
X-GitHub-Login: EricAtORS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

    When trying to make the neo4j bolt service open to the public, I get this error:
```
Dec 06 01:13:25 LABPC neo4j[72913]: Validating Neo4j configuration: /var/lib/neo4j/conf/neo4j.conf
Dec 06 01:13:25 LABPC neo4j[72913]: 1 issue found.
Dec 06 01:13:25 LABPC neo4j[72913]: Error: Error evaluating value for setting 'server.bolt.advertised_address'. Failed to validate '0.0.0.0:7687' for 'server.bolt.advertised_address': advertised address cannot be '0.0.0.0'
```
## Steps To Reproduce

Steps to reproduce the behavior:

    1. Enable the neo4j module with the following settings:
```
  services.neo4j = {
    enable = true;
    https.enable = false;
    bolt = {
      # tlsLevel = "OPTIONAL";
      tlsLevel = "DISABLED";
      listenAddress = "0.0.0.0:7687";
    };
  };

```
## Expected behavior

I expect neo4j bolt to be able to listen to port 7687 on any address, not just localhost (the default)

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241130.62c435d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source`
    ## Notify maintainers

    ---

    Note for maintainers: Please tag this issue in your PR.
    @patternspandemic
    ---

    Add a :+1: [reaction] to [issues you find important].

    [reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
    [issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362317
