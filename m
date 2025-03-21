From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-web: options.enableBookConversion fails due to missing 'calibredb'
Date: Fri, 21 Mar 2025 00:33:46 +0000
Message-ID: <391702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391702
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Book conversion fails with the following error:
```
ERROR {cps.tasks.convert:210} Ebook-converter failed: [Errno 2] No such file or directory: 'calibredb'
```

### Steps to reproduce

- Enable calibre-web 

```
  services.calibre-web = {
    enable = true;
    options = {
      enableBookConversion = true;
    };

  };
```

- Choose a book, open `Edit metadata` menu

- Try to convert it to another format.

`Book successfully queued for converting to PDF`

- On the `Tasks` page the job status is failed:

User | Task | Status | Progress | Run Time | Start Time | Actions
-- | -- | -- | -- | -- | -- | --
admin | Convert: EPUB -> PDF: The Twelve-Factor App | Failed | 100 % | 0s | 3/21/25, 3:55 AM |  


- check `journalctl -u calibre-web.service` logs


### Expected behaviour

successfully convert the book

### Screenshots

_No response_

### Relevant log output

```console
Mar 21 03:55:48 t70 calibre-web[31407]: [2025-03-21 03:55:48,322]  INFO {cps.editbooks:320} converting: book id: 27 from: EPUB to: PDF
Mar 21 03:55:48 t70 calibre-web[31407]: [2025-03-21 03:55:48,334]  INFO {cps.tasks.convert:159} Book id 27 - target format of .pdf does not exist. Moving forward with convert.
Mar 21 03:55:48 t70 calibre-web[31407]: [2025-03-21 03:55:48,351]  INFO {cps.tasks.convert:206} ebook converter failed with error while converting book
Mar 21 03:55:48 t70 calibre-web[31407]: [2025-03-21 03:55:48,352] ERROR {cps.tasks.convert:210} Ebook-converter failed: [Errno 2] No such file or directory: 'calibredb'
```

### Additional context

I also tried adding the calibre package to environment and systemd packages but it didn't fix the issue:
```
  environment.systemPackages = [
    pkgs.calibre
    pkgs.calibre-web
  ];

  systemd.packages = [
    pkgs.calibre
    pkgs.calibre-web
  ];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`


### Notify maintainers


@pborzenkov 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/391702
