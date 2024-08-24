From: "TonyBostonTB" <TonyBostonTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graylog rootPasswordSha2 never works, no login possible
Date: Sat, 24 Aug 2024 08:19:36 +0000
Message-ID: <336972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336972
X-GitHub-Login: TonyBostonTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed graylog including mongodb and opensearch but when I try to login, it always fails with 
`INFO : org.graylog2.shared.security.SessionCreator - Invalid credentials in session create request. Actor: "urn:graylog:user:admin"`

I tried with different graylog packages, none of them works for me.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add config like this
```
  services = {
    graylog = {
      enable = true;
      extraConfig = ''
        http_external_uri = https://graylog.example.com/
      '';
      elasticsearchHosts = [ "http://127.0.0.1:9200" ];
      package = pkgs.graylog-6_0;
      passwordSecret = config.sops.secrets.graylog-passwordSecret.path;
      rootPasswordSha2 = config.sops.secrets.graylog-rootPasswordSha2.path;
    };
    mongodb = {
      enable = true;
    };
    opensearch = {
      enable = true;
      settings = {
        "cluster.name" = "my-cluster";
      };
    };
```
3. go to the login page and try to login as 'admin' with set password

### Expected behavior
I am able to login

### Notify maintainers
@bbenno 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.20240810.a781ff3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/61502m9h1jl40j7sxbcyjdm6qi1k7x97-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336972
