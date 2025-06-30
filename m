From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redmine: Service fails to start
Date: Mon, 30 Jun 2025 07:59:57 +0000
Message-ID: <421178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421178
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When starting redmine, the following error comes up:
```
redmine-pre-start[24572]: bundler: failed to load command: rake (/nix/store/gxxavy7lq0zcp90lhbdfxk091q57xkyp-redmine-env-6.0.5/lib/ruby/gems/3.3.0/bin/rake)
redmine-pre-start[24572]: /nix/store/9jslgkvdkn42hlc52mr25f37jsa5rxga-ruby-3.3.8/lib/ruby/3.3.0/bundler/definition.rb:419:in `ensure_equivalent_gemfile_and_lockfile': Some dependencies were deleted from your gemfile, but the lockfile can't be updated because frozen mode is set (Bundler::ProductionError)
redmine-pre-start[24572]: You have deleted from the Gemfile:
redmine-pre-start[16335]: * webrick
redmine-pre-start[16335]: Run `bundle install` elsewhere and add the updated ../../../ws34cry77kb0hjix1zvbpbj4286mhbw3-gemfile-and-lockfile/Gemfile to version control.
```


### Steps to reproduce

I created a container with just the redmine service to test if the issue was related to any local configuration, but that doesn't seem to be the case:
```
  # redmine to test if package is broken
  containers.redtest = {
    autoStart = true;
    config =
      { config, pkgs, ... }:
      {
        system.stateVersion = "25.05";
        time.timeZone = "Europe/Brussel";
        # redmine
        services.redmine = {
          enable = true;
          port = 5500;
          database.createLocally = true;
        };
      };
  };
```

### Expected behaviour

Redmine should start up without gemfile errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I suspect #412665 caused this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.804570.c7ab75210cb8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zlc6g9gnww4c7ab6pyl16abql29wi3df-nixos-25.05/nixos`

### Notify maintainers

@felixsinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421178
