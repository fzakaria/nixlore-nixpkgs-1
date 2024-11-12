From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: aliased options don't provide their options via `getSubOptions`
Date: Tue, 12 Nov 2024 18:53:38 +0000
Message-ID: <355488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355488
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Context
`type.getSubOptions` is a reliable way to access the options that a submodule provides. Here's an example of its usage within a repl environment: 

```nix
nix-repl> nixosConfigurations.HOSTNAME.type.getSubOptions []
{
  _module = { ... };
  appstream = { ... };
  assertions = { ... };
  baseVars = { ... };
  boot = { ... };
  console = { ... };
  containers = { ... };
# etc, more nixos module options
```

`nixd` relies on this function for providing completions for submodules.

# Example
`lib` provides a function `mkAliasOptionModule`. I personally use this within my configuration to give quick access to home-manager settings (aliasing `home-manager.users.MYUSERNAME` to `hm`. However, the buggy behavior comes from any alias, so I'll use the example of aliasing `environment` to `env`.

This alias could be created like this: 
```nix
imports =
[
  ( lib.mkAliasOptionModule ["env"] ["environment"] )
];

```
This works, and now this would be a valid use of the option: 
```nix
env.systemPackages = with pkgs; 
[
  git
]; 
```

# The issue
When inspecting this alias via the repl, `getSubOptions` does *not* work as expected.: 
```nix
nix-repl> nixosConfigurations.HOSTNAME.options.env.type.getSubOptions []
{
  _module = { ... };
}
```

The Nixd completions *should* show something like this: 
![image](https://github.com/user-attachments/assets/37f77515-09d4-4d95-ae7d-9c10ff76ef9e)
But instead, they show this:
![image](https://github.com/user-attachments/assets/19624b64-9972-430d-a739-f21d9b33b081)

I don't believe this is a fault of Nixd, but instead a fault of `mkAliasOptionModule`. `getSubOptions` provides a unified experience in every other case, so it should be expected that it works the same for an aliased option.

### Additional context
See https://github.com/nix-community/nixd/issues/615 where I first brought this issue up, and was recommended to create an issue here.


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355488
