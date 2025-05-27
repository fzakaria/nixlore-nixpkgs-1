From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firefox: `ExtensionSettings` collides with `languagePacks` (and must be forced in any case)
Date: Tue, 27 May 2025 11:05:17 +0000
Message-ID: <411363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411363
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When setting some `programs.firefox.ExtensionSettings` manually, you'll get a multiple definitions error, even when not using `programs.firefox.languagePacks`... although they'll be always used anyway.

### Steps to reproduce

Use this module:

```nix
{
  programs.firefox = {
    enable = true;
    policies.ExtensionSettings."{aecec67f-0d10-4fa7-b7c7-609a2db280cf}" = {
      install_url = "https://addons.mozilla.org/firefox/downloads/latest/{aecec67f-0d10-4fa7-b7c7-609a2db280cf}/latest.xpi";
      installation_mode = "normal_installed";
    };
  };
}
```

### Expected behaviour

Shouldn't fail. Duplicate values for `ExtensionSettings` should be merged.

### Screenshots

_No response_

### Relevant log output

```console
error: The option `programs.firefox.policies.ExtensionSettings' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/grk8jj19d5f4613b813nb5r5kv1fp23r-source/modules/nixos/role-functional':
           [
             {
               install_url = "https://addons.mozilla.org/firefox/downloads/latest/{446900e4-71c2-419f-a6a7-df9c091e268b}/latest.xpi";
               installation_mode = "normal_installed";
             }
           ...
       - In `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source/nixos/modules/programs/firefox.nix': { }
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

### Additional context

It looks like the firefox module expects policies to be empty by default: https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/nixos/modules/programs/firefox.nix#L334

However, it sets some policies by default by itself: https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/nixos/modules/programs/firefox.nix#L339-L356

Thus, the former statement will never be true, and the policies file will always be created. Any system with just `programs.firefox.enable = true` has an `/etc/firefox/policies/policies.json` file with these contents:

```json
{
  "policies": {
    "DisableAppUpdate": true,
    "ExtensionSettings": {},
    "Preferences": {}
  }
}
```

Noticed how it has an empty `ExtensionSettings`? Well, that one is the one that collides with my supposedly valid configuration.

IMHO Those should be merged with my choices, or at least should be marked as `lib.mkDefault`, or only generated when there are actually real langpacks.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`


### Notify maintainers

@danth    @linsui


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
GitHub: https://github.com/NixOS/nixpkgs/issues/411363
