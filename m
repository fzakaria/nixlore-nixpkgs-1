From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgbackup: combination of `dumpCommand` and `paths` impossible
Date: Sun, 16 Mar 2025 21:43:32 +0000
Message-ID: <390503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390503
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In normal borg it is possible to create an archive from both stdin input and additional paths. The module wrapper explicitly [denies this](https://github.com/NixOS/nixpkgs/blob/c80f6a7e10b39afcc1894e02ef785b1ad0b0d7e5/nixos/modules/services/backup/borgbackup.nix#L236).

### Steps to reproduce

Add the following to any nixos config
```nix
{
  services.borgbackup.jobs."testjob" = {
    repo = "something";
    encryption.mode = "none";
    paths = [ "/some/path" ];
    dumpCommand = pkgs.writeShellScript "dumpCommand" "cat /etc/NIXOS";
  };
}
```

### Expected behaviour

The module doesn't explicitly hinder borg functionality.

### Additional context

It is possible when using borg manualy.

```sh
cd $(mktemp -d)
borg init -e none repo
echo testdata > file1
echo otherdata > file2

cat file2 | borg create repo::archive - file1

borg list repo::archive

#rm -r $(pwd)
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`



### Notify maintainers

@dotlambda @Scrumplex 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390503
