From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android Studio with nixpkgs-provided SDK does not work
Date: Sun, 10 Nov 2024 19:20:34 +0000
Message-ID: <355045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355045
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `android-studio` package when provided with a custom SDK using `withSdk`, simply does not work because the filesystem is read-only.

### Steps To Reproduce

You can put this inside a dev shell:
```nix
with pkgs;
mkShell {
  buildInputs = [
    (android-studio.withSdk
      (androidenv.composeAndroidPackages {
        platformVersions = [ "34" ];
        includeEmulator = true;
        includeSystemImages = true;
        includeNDK = true;
      }).androidsdk
    )
  ];
};
```
### Expected behavior
Android Studio should function correctly with the custom SDK.

### Screenshots

![image](https://github.com/user-attachments/assets/8b745056-39e3-49ff-ae2b-dd9b0470a7f7)
![image](https://github.com/user-attachments/assets/bf43ed30-34ca-4d1e-b635-3c98df7d26b7)
![image](https://github.com/user-attachments/assets/523e58f6-397e-43e9-b76a-d105f112a4f3)

### Notify maintainers

@alapshin @johnrtitor @numinit @hadilq

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355045
