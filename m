From: "f0rdprefect" <f0rdprefect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /dev/uinput needs proper permissions for dotool to work
Date: Fri, 22 Nov 2024 21:56:17 +0000
Message-ID: <358258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358258
X-GitHub-Login: f0rdprefect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`dotool` will not work properly unless `/dev/uinput` permissions allow user to write. 

## Steps To Reproduce

setup minimal system with dotool installed 

--> `/dev/uinput` will have permissions `600`



Steps to reproduce the behavior:

```
dotool

dotool: failed to create virtual keyboard device: could not open device file

```

## Expected behavior

dotool to include something to set up correct permissions to `/dev/uninput`


## Additional context

Sorry I am not sure what the right nix way would be. I found this whole behavior by removing steam from my config and suddenly I could no longer use `rofi-rbw` in conjunction with `dotool`.

putting 

```
  hardware.steam-hardware.enable = true;
```

In my config fixes the permissions for me. 

## Notify maintainers

@dit7ya 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358258
