From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: NixOS options to create Samba share path if do not exist
Date: Wed, 10 Jul 2024 13:11:56 +0000
Message-ID: <326121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326121
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

For any given configuration with an NFS or Samba service defined, the configuration cannot be used to install NixOS. The services must be disabled first because the paths that NFS or Samba are trying to share do not exist. This requires the system to have a separate install configuration from their production configuration requiring two rebuilds and some external script to create the paths. This is both annoying to maintain and breaks the chain of reproducibility that NixOS has much success with. I believe its integral to the design of NixOS to favor creating such paths for the ability to install with a single configuration and also to not rely on external scripts.

## Issue Description

There should be a NixOS option for both NFS and Samba configuration to automatically create respective share paths. This could be named something like `services.nfs.server.autoCreate` and `services.samba.autoCreate` which would either be of an enable option type or a list of paths to create during build. This doesn't seem too outside the scope of NixOS with other configurations such as `environment.etc` and `systemd.tmpfiles` / `systemd.user.tmpfiles`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326121
