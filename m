From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/omnom: doesn't start
Date: Tue, 20 May 2025 11:04:19 +0000
Message-ID: <409033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409033
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The omnom service doesn't work. There's also no NixOS test for this module.

### Steps to reproduce

1. use this configuration
```nix
{
  services.omnom.enable = true;
}
```
2. nixos-rebuild switch

### Expected behaviour

Service starts

### Screenshots

_No response_

### Relevant log output

```console
May 20 09:53:53 localhost systemd[1]: Started omnom.service.
May 20 09:53:53 localhost omnom-start[128583]: panic: mkdir /data: permission denied
May 20 09:53:53 localhost omnom-start[128583]: goroutine 1 [running]:
May 20 09:53:53 localhost omnom-start[128583]: github.com/asciimoo/omnom/cmd.initStorage()
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/cmd/cmd.go:44 +0xb4
May 20 09:53:53 localhost omnom-start[128583]: github.com/asciimoo/omnom/cmd.initDB(0xc0000b4b00?, {0xd6e83a?, 0x4?, 0xd6e762?})
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/cmd/cmd.go:31 +0x13
May 20 09:53:53 localhost omnom-start[128583]: github.com/spf13/cobra.(*Command).execute(0x137a460, {0xc000199b80, 0x2, 0x2})
May 20 09:53:53 localhost omnom-start[128583]:         github.com/spf13/cobra@v1.8.1/command.go:974 +0xa2e
May 20 09:53:53 localhost omnom-start[128583]: github.com/spf13/cobra.(*Command).ExecuteC(0x137a180)
May 20 09:53:53 localhost omnom-start[128583]:         github.com/spf13/cobra@v1.8.1/command.go:1117 +0x44f
May 20 09:53:53 localhost omnom-start[128583]: github.com/spf13/cobra.(*Command).Execute(...)
May 20 09:53:53 localhost omnom-start[128583]:         github.com/spf13/cobra@v1.8.1/command.go:1041
May 20 09:53:53 localhost omnom-start[128583]: github.com/asciimoo/omnom/cmd.Execute()
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/cmd/cmd.go:223 +0x1a
May 20 09:53:53 localhost omnom-start[128583]: main.main()
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/omnom.go:8 +0xf
May 20 09:53:53 localhost systemd[1]: omnom.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
May 20 09:53:53 localhost systemd[1]: omnom.service: Failed with result 'exit-code'.
```

### Additional context

https://github.com/NixOS/nixpkgs/pull/357830#issuecomment-2893182365

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source`

### Notify maintainers

@eljamm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409033
