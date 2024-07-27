From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to configure additional trusted Certificates for Keycloak
Date: Sat, 27 Jul 2024 20:51:19 +0000
Message-ID: <330505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330505
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm running keycloak at home, and it talks to an LDAP server, that uses SSL, but with my own internal Root CA. I can't figure out how to get that Root CA added to either the JDK, or to Keycloak. [Keycloak has documentation](https://www.keycloak.org/server/keycloak-truststore) on how to do this, but I can't find an `/etc/keycloak` that I would expect to see to do this with.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Keycloak
2. have an LDAP server that uses a private SSL certificate
3. Try to have keycloak talk to that LDAP server.

### Expected behavior
I'd like to be able to configure the Root Trusted SSL Certs somehow.

### Additional context
I found [this thread](https://discourse.nixos.org/t/custom-ssl-certificates-for-jdk/18297/23?u=beepdog) but it doesn't work well in flakes, and I have tried various permutations, but I don't have enough experience with nix to know how to do this properly.

### Notify maintainers

@ngerstle 
@talyz 
@NickCao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.20240721.63d37cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/lzhqf5y9dcgfkg5f7f96jjc814pgrsqy-source`
```

[Nix flake configuration](https://forge.light.kow.is/kowis-projects/nixos-configuration/src/branch/main/hosts/keycloak/default.nix) 

Thanks so much!
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330505
