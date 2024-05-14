From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: 467.0.0 -> 475.0.0
Date: Tue, 14 May 2024 08:41:20 +0000
Message-ID: <311598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311598
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update to the latest Google Cloud SDK

See: https://cloud.google.com/sdk/docs/release-notes#47500_2024-05-07

This is a replacement of #306237 as 3 new versions has been released since.

## Things done

Verified all plugins install properly:
```
$ nix build --print-build-logs --impure --expr 'let pkgs = import ./. {}; in pkgs.google-cloud-sdk.withExtraComponents (with pkgs.google-cloud-sdk.components; [anthos-auth anthoscli app-engine-go app-engine-grpc app-engine-java app-engine-python app-engine-python-extras 
appctl bigtable cbt cloud-build-local cloud-datastore-emulator cloud-firestore-emulator cloud-run-proxy cloud-sql-proxy cloud-spanner-emulator cloud_sql_proxy config-connector docker-credential-gcr enterprise-certificate-proxy gcloud-crc32c gcloud-man-pages gke-gcloud-au
th-plugin harbourbridge istioctl kpt kubectl kubectl-oidc kustomize local-extract log-streaming minikube nomos package-go-module pkg pubsub-emulator skaffold spanner-migration-tool terraform-tools])'
```
```
$ ./result/bin/gcloud components list                                                                                                                                                                                                                                 (17.96s) 

Your current Google Cloud CLI version is: 475.0.0
The latest available version is: 475.0.0

┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                                  Components                                                 │
├───────────┬──────────────────────────────────────────────────────┬──────────────────────────────┬───────────┤
│   Status  │                         Name                         │              ID              │    Size   │
├───────────┼──────────────────────────────────────────────────────┼──────────────────────────────┼───────────┤
│ Installed │ App Engine Go Extensions                             │ app-engine-go                │   4.7 MiB │
│ Installed │ Appctl                                               │ appctl                       │  21.0 MiB │
│ Installed │ Artifact Registry Go Module Package Helper           │ package-go-module            │   < 1 MiB │
│ Installed │ BigQuery Command Line Tool                           │ bq                           │   1.7 MiB │
│ Installed │ Bundled Python 3.11                                  │ bundled-python3-unix         │  74.9 MiB │
│ Installed │ Cloud Bigtable Command Line Tool                     │ cbt                          │  17.3 MiB │
│ Installed │ Cloud Bigtable Emulator                              │ bigtable                     │   7.3 MiB │
│ Installed │ Cloud Datastore Emulator                             │ cloud-datastore-emulator     │  36.2 MiB │
│ Installed │ Cloud Firestore Emulator                             │ cloud-firestore-emulator     │  45.1 MiB │
│ Installed │ Cloud Pub/Sub Emulator                               │ pubsub-emulator              │  63.7 MiB │
│ Installed │ Cloud Run Proxy                                      │ cloud-run-proxy              │  13.3 MiB │
│ Installed │ Cloud SQL Proxy v2                                   │ cloud-sql-proxy              │  13.8 MiB │
│ Installed │ Cloud Spanner Emulator                               │ cloud-spanner-emulator       │  36.5 MiB │
│ Installed │ Cloud Spanner Migration Tool                         │ harbourbridge                │  20.9 MiB │
│ Installed │ Cloud Storage Command Line Tool                      │ gsutil                       │  11.3 MiB │
│ Installed │ Google Cloud CLI Core Libraries                      │ core                         │  18.5 MiB │
│ Installed │ Google Cloud CRC32C Hash Tool                        │ gcloud-crc32c                │   1.2 MiB │
│ Installed │ Google Container Registry's Docker credential helper │ docker-credential-gcr        │   1.8 MiB │
│ Installed │ Kustomize                                            │ kustomize                    │   4.3 MiB │
│ Installed │ Log Streaming                                        │ log-streaming                │  13.9 MiB │
│ Installed │ Minikube                                             │ minikube                     │  35.4 MiB │
│ Installed │ Nomos CLI                                            │ nomos                        │  28.7 MiB │
│ Installed │ On-Demand Scanning API extraction helper             │ local-extract                │  14.4 MiB │
│ Installed │ Skaffold                                             │ skaffold                     │  24.1 MiB │
│ Installed │ Spanner migration tool                               │ spanner-migration-tool       │  23.5 MiB │
│ Installed │ Terraform Tools                                      │ terraform-tools              │  66.1 MiB │
│ Installed │ anthos-auth                                          │ anthos-auth                  │  22.0 MiB │
│ Installed │ config-connector                                     │ config-connector             │  56.7 MiB │
│ Installed │ enterprise-certificate-proxy                         │ enterprise-certificate-proxy │   8.6 MiB │
│ Installed │ gcloud Alpha Commands                                │ alpha                        │   < 1 MiB │
│ Installed │ gcloud Beta Commands                                 │ beta                         │   < 1 MiB │
│ Installed │ gcloud app Java Extensions                           │ app-engine-java              │ 126.2 MiB │
│ Installed │ gcloud app Python Extensions                         │ app-engine-python            │   5.0 MiB │
│ Installed │ gcloud app Python Extensions (Extra Libraries)       │ app-engine-python-extras     │   < 1 MiB │
│ Installed │ gke-gcloud-auth-plugin                               │ gke-gcloud-auth-plugin       │   7.9 MiB │
│ Installed │ istioctl                                             │ istioctl                     │  24.0 MiB │
│ Installed │ kpt                                                  │ kpt                          │  14.4 MiB │
│ Installed │ kubectl                                              │ kubectl                      │   < 1 MiB │
│ Installed │ kubectl-oidc                                         │ kubectl-oidc                 │  22.0 MiB │
│ Installed │ pkg                                                  │ pkg                          │           │
└───────────┴──────────────────────────────────────────────────────┴──────────────────────────────┴───────────┘
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311598
base-commit: c6cdd6537a3d5c9703d99385d38c268518c79651
