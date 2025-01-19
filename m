From: "patata3000" <patata3000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanata: filtering device doesn't work
Date: Sun, 19 Jan 2025 13:51:43 +0000
Message-ID: <375065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375065
X-GitHub-Login: patata3000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Kanata on laptop. I have the laptop keyboard and Kanata is working well with it. I have another keyboard on which I don't want Kanata running.

It's a zsa keyboard. Ergodox EZ

### Steps to reproduce

Use a Kanata feature with plugged keyboard.

I my case, I hold space and press t (ergol equivalent for k) and it acts as if I press arrow up.

### Expected behaviour

Config shouldn't apply to plugged keyboard

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```
{
  services.kanata = {
    enable = true;
    keyboards = {
      internalKeyboard = {
        devices = [
          "/dev/input/by-path/platform-i8042-serio-0-event-kbd"
        ];
        configFile = ./kanata/kanata.kbd;
      };
    };
  };
}
```

### System metadata

Not with my computer right now. Will add it later.

### Notify maintainers

@jian-lin 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375065
