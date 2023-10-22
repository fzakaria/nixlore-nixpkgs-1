From: "hrsto" <hrsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip and fetchurl hash differs for the same file
Date: Sun, 22 Oct 2023 18:35:44 +0000
Message-ID: <262786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262786
X-GitHub-Login: hrsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Downloading a file with fetchurl works and hash is as expected. Downloading the same file with fetchzip will error out due to different hash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Fetch URL for apache kafka: https://downloads.apache.org/kafka/3.6.0/kafka_2.13-3.6.0.tgz
2. Its sha512 hash: https://downloads.apache.org/kafka/3.6.0/kafka_2.13-3.6.0.tgz.sha512
3. Download it via fetchurl - works OK
4. Download it via fetchzip - will show different hash

### Expected behavior
fetchzip uses fetchurl to first download the file and then extract its contents, it's expected to work the same for the same file.

### Screenshots

fetchurl:
![image](https://github.com/NixOS/nixpkgs/assets/28543548/37ffa573-ff83-48c9-b491-10439e47a908)

Result of build with fetchurl:
![image](https://github.com/NixOS/nixpkgs/assets/28543548/2c416eb1-48aa-4399-9876-f799546ae125)

fetchzip:
![image](https://github.com/NixOS/nixpkgs/assets/28543548/d854808f-8038-45d4-b8b6-281bf42b70c3)

Result of build with fetchzip:
![image](https://github.com/NixOS/nixpkgs/assets/28543548/7605bcff-5052-4005-8754-45d09d8866fb)

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.05 (Stoat), 23.05.4420.679cadfdfed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262786
