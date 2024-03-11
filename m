From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The type for options.services.unbound.settings is too narrow
Date: Mon, 11 Mar 2024 21:21:48 +0000
Message-ID: <295126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295126
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The type for options.services.unbound.settings is too narrow, it precludes valid configs. Case in point,

```nix
{
config.services.unbound.settings.server.view = [{
  name = "foo";
  local-data = [
    "\"example.com 100500 IN A 1.2.3.4\""
  ];
}];
}
```
breaks with

> A definition for option `services.unbound.settings.server.view."[definition 1-entry 2]"` is not of type `signed integer or string or boolean or floating point number`.

Overriding by something like this fixes it:

```nix
{
options.services.unbound.settings.server.view = lib.mkOption {
  type = lib.types.anything;
};
}
```

I'm sure there are other examples. The problem is the type definition doesn't allow nested attrsets beyond the top level, despite the rest of the code handling that just fine:

https://github.com/NixOS/nixpkgs/blob/3030f185ba6a4bf4f18b87f345f104e6a6961f34/nixos/modules/services/networking/unbound.nix#L125-L135

Unfortunately, I'm not proficient enough with nix modules to fix this properly (and by "properly" I mean use a more sensible type than `anything`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to add views config to unbound (see silly example above)
2. Attempt to build the configuration, or simply deep-evaluate (e.g. with `:p`) `config.services.unbound.settings` in REPL.
3. Observe the failure

### Expected behavior

I expect my config to work without nix getting in my way.

### Screenshots

N/A

### Additional context

Reproduced on d946372f5aec57986015fd001d4958a3cac74a0f, but `master` has the same narrow option type definition.

### Notify maintainers

I couldn't find who's supposed to be maintaining the module, so here goes...

- @rissson, as you've introduced the type in question
- @SuperSandro2000, as you're the last one to touch the module
- @ajs124, @das_j since you're listed as unbound package maintainers, thus this may (or may not) be of interest

### Metadata

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.20240213.d946372`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---
```
Note: channel nixpkgs are irrelevant, I'm on flakes.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295126
