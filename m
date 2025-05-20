From: "madsamjp" <madsamjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql16Packages.postgis: enabling postgis_raster extension fails and crashes postgresql
Date: Tue, 20 May 2025 22:08:27 +0000
Message-ID: <409210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409210
X-GitHub-Login: madsamjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I've tried on a couple of different machines, and the issue is the same. I can enable postgis, but not postgis_raster.
```
postgres=# create extension postgis;
CREATE EXTENSION
postgres=# create extension postgis_raster;
server closed the connection unexpectedly
        This probably means the server terminated abnormally
        before or while processing the request.
The connection to the server was lost. Attempting reset: Failed.
The connection to the server was lost. Attempting reset: Failed.
```
Here is my configuration:
```nix
  services.postgresql = {
    enable = true;
    enableJIT = true;
    package = pkgs.postgresql_16;
    extensions = with pkgs.postgresql_16.pkgs; [postgis];
    enableTCPIP = true;
    settings = {
      max_connections = "100";
      shared_buffers = "2GB";
      effective_cache_size = "6GB";
      maintenance_work_mem = "1GB";
      checkpoint_completion_target = "0.9";
      wal_buffers = "16MB";
      default_statistics_target = "500";
      random_page_cost = "1.1";
      effective_io_concurrency = "200";
      work_mem = "17476kB";
      huge_pages = "off";
      min_wal_size = "4GB";
      max_wal_size = "16GB";
      max_worker_processes = "6";
      max_parallel_workers_per_gather = "3";
      max_parallel_workers = "6";
      max_parallel_maintenance_workers = "3";
    };
    authentication = pkgs.lib.mkOverride 10 ''
      #type database DBuser origin-address auth-method
      local   all             postgres                               peer
      host    all             all             0.0.0.0/24             scram-sha-256
      local   replication     all                                    peer
      host    replication     all             127.0.0.1/32           scram-sha-256
    '';
  };
```

### Steps to reproduce

Use my config example from above.

### Expected behaviour

na

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 24.11 (Vicuna), 24.11.20250520.595c22c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/9zhx54f8crn4csg32ay401ykv4y3pzkz-source`


### Notify maintainers


@MarcWeber @autra @imincik @l0b0 @nh2 @nialov @sikmir  @willcohen 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/409210
