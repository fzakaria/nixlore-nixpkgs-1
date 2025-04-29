From: "Petemir" <Petemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki-sync-server: unit failed to start while creating SYNC_BASE
Date: Tue, 29 Apr 2025 08:44:36 +0000
Message-ID: <402771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402771
X-GitHub-Login: Petemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I am trying to enable the `anki-sync-server` package on my nixOS machine with a baseDirectory that lies on my home path (e.g. ~/data/anki). After building my configuration, the unit service fails to start. See attached log.

I tried to give `777` permissions to the directories just to check if that would have allowed the unit to start, but it continues to fail. I am not sure what would be the necessary permissions on the directory, and I haven't found anything else among the options.

### Steps to reproduce

* Enable the package and set the baseDirectory somewhere on your home
```
{
  environment.systemPackages = with pkgs; [
    pkgs.anki-sync-server
  ];

  services.anki-sync-server = {
    enable = true;
 
    baseDirectory = "~/data/anki";
  };
}
```
* Rebuild the configuration.

### Expected behaviour

I expect the baseDirectory to be created automatically or, if it has been already created, to be used without problems.

### Screenshots

_No response_

### Relevant log output

```console
apr 29 10:35:38 host anki-sync-server-run[1731185]: unable to create server
apr 29 10:35:38 host anki-sync-server-run[1731185]: Caused by these errors (recent errors listed first):
apr 29 10:35:38 host anki-sync-server-run[1731185]:   1: creating SYNC_BASE
apr 29 10:35:38 host anki-sync-server-run[1731185]:   2: Create "/home/user/data/anki/username"
apr 29 10:35:38 host anki-sync-server-run[1731185]:   3: Permission denied (os error 13)
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.716947.26d499fc9f1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@martinetd 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402771
