From: "brumik" <brumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama: Ollama always rebuilds
Date: Mon, 26 May 2025 08:26:03 +0000
Message-ID: <411055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411055
X-GitHub-Login: brumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Currently Ollama is awlays rebuilding when I run `nixos-rebuild switch` no matter what changed in the configuration file. This is also a pretty lengthy process.

### Steps to reproduce

Set up ollama for example using the service:

```nix
    services.ollama = {
      enable = true;
      host = "127.0.0.1";
      acceleration = "cuda";
      port = 11434;
    };
```

Build the system (observer lengthy c compilations).

Now chage something unrelated to ollama package, for example add a new package to the config:
```nix
  environment.systemPackages = with pkgs;
    [ btop ];
```

Build the system and observe that the lengthy c compilations run again.

### Expected behaviour

We recompile the pacakge only when related changes happen

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1yvl4w6xbqz33m5xffwy8811lad2gqw4-source`

### Notify maintainers

@abysssol 
@dit7ya 
@elohmeier 
@prusnak 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/411055
