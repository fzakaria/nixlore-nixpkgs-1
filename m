From: "nickodei" <nickodei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roslyn-ls: readonly filesystem error (on NixOS) because of cache folder created in nix store
Date: Thu, 23 Jan 2025 19:06:31 +0000
Message-ID: <376199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376199
X-GitHub-Login: nickodei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When you want to run the Roslyn `LanguageServer` on NixOS, you get an error because the `LanguageServer` wants to create a folder in the same Assembly location, which is read-only and therefore the application crashes.

This path is unfortunately not configurable: (commit from roslyn repo)

![Image](https://github.com/user-attachments/assets/9bcc0c68-e887-43f5-ab96-08a2a9f3ee00)


Additional Info: https://github.com/dotnet/roslyn/blame/7c1d17a8f4c6d6b21fbdd7655e4e4ac294c0538a/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Program.cs#L102

### Steps to reproduce

Get the package:  `nix-shell -p roslyn-ls` (when on unstable).
Start the LanguageServer: `Microsoft.CodeAnalysis.LanguageServer --logLevel Information --extensionLogDirectory ~/logs`

See Screenshots

### Expected behaviour

The `LanguageServer` should not crash

### Screenshots


![Image](https://github.com/user-attachments/assets/a7216c1a-e432-4a5c-953e-c516cc40a08d)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`

### Notify maintainers

---

@konradmalik 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376199
