From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice-documentserver: cannot print or create PDF
Date: Wed, 26 Feb 2025 12:11:12 +0000
Message-ID: <385236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385236
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Using nextcloud, I cannot print or create PDF from onlyoffice (docs, presentation and spreadsheets) once any text is present.

The bug doesn't occur if the document has no text (images and drawings works), I tested with multiples font families and it failed with all of them.

### Steps to reproduce

Here a basic config I used to reproduce the bug in a clean environment:

```nix
let
  nextcloudDomain = "nextcloud.internal";
  onlyofficeDomain = "onlyoffice.internal";
  nextcloudPassword = pkgs.writeText "nextcloud-password" "password";
  onlyofficeSecret = pkgs.writeText "onlyoffice-secret" "secret";

in {
  services.onlyoffice = {
    enable = true;
    hostname = onlyofficeDomain;
    jwtSecretFile = toString onlyofficeSecret;
  };

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud30;
    hostName = nextcloudDomain;
    config = {
      adminpassFile = toString nextcloudPassword;
      dbtype = "sqlite";
    };
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps) onlyoffice;
    };
  };
}
```

After installation:
1. Log in http://nextcloud.internal (`root / password`)
2. Setup `Administration Settings > Onlyoffice`
3. Create a new document

### Expected behaviour

Should be able to print and create PDFs

### Screenshots

Error displayed by onlyoffice:

![Image](https://github.com/user-attachments/assets/151635dd-2dee-4fcb-8fe5-76f8264537b6)

### Relevant log output

```console
Feb 26 12:54:11 nixos systemd-coredump[3038]: [🡕] Process 3036 (x2t) of user 990 dumped core.

                                              Stack trace of thread 3036:
                                              #0  0x00007f683d9484a2 n/a (libPdfFile.so + 0x3484a2)
                                              #1  0x00007f683d94bec6 n/a (libPdfFile.so + 0x34bec6)
                                              #2  0x00007f683d94c89a n/a (libPdfFile.so + 0x34c89a)
                                              #3  0x00007f683d956afb n/a (libPdfFile.so + 0x356afb)
                                              #4  0x00007f683f9a584a _ZN22NSOnlineOfficeBinToPdf23ConvertBufferToRendererEPhlP20IMetafileToRenderter (libgraphics.so + 0x7a584a)
                                              #5  0x00007f683d96e483 n/a (libPdfFile.so + 0x36e483)
                                              #6  0x00007f683d96e7d0 n/a (libPdfFile.so + 0x36e7d0)
                                              #7  0x00007f683d9434dc _ZN8CPdfFile25OnlineWordToPdfFromBinaryERKNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEES7_P21CConvertFromBinParams (libPdfFile.so + 0x3434dc)
                                              #8  0x000000000053890d n/a (n/a + 0x0)
                                              #9  0x000000000054370b n/a (n/a + 0x0)
                                              #10 0x000000000048624c n/a (n/a + 0x0)
                                              #11 0x00007f683a22a1fe n/a (n/a + 0x0)
                                              ELF object binary architecture: AMD x86-64
Feb 26 12:54:11 nixos onlyoffice-wrapper[1292]: [2025-02-26T12:54:11.632] [ERROR] [localhost] [314786365] [userId] nodeJS - stdout:
Feb 26 12:54:11 nixos onlyoffice-wrapper[1292]: [2025-02-26T12:54:11.632] [ERROR] [localhost] [314786365] [userId] nodeJS - stderr:
Feb 26 12:54:11 nixos onlyoffice-wrapper[1292]: [2025-02-26T12:54:11.632] [ERROR] [localhost] [314786365] [userId] nodeJS - ExitCode (code=0;signal=SIGSEGV;error:-80)
```

### Additional context

The bug has been tested and reproduced in NixOS 24.05, 24.11 and unstable.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`
 ```

### Notify maintainers

@SuperSandro2000 ❤️

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385236
