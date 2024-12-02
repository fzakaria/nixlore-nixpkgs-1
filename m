From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK apps are rendered incorrectly (using vulkan?)
Date: Mon, 02 Dec 2024 21:00:21 +0000
Message-ID: <361216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361216
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

My PC was using the unstable channel for a while now. I have not updated the channel locally for about two-three months. I now switched to the stable 24.11. Since this switch, the [LACT application](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/la/lact/package.nix) fails to start. There is already an [issue](https://github.com/ilya-zlobintsev/LACT/issues/409) and a temporary solution in their repo. It seems like the issue occurs because the application is being rendered using vulkan, instead of OpenGL.

Has there been a distro-wide change or is just this application rendered using Vulkan?
The source of the LACT nix package mentions vulkan, but my understanding of the nix language is not good enough to make sense of how vulkan is used.

## Steps To Reproduce

Run `lact` in the terminal:
```
2024-12-02T20:43:21.885666Z  INFO lact_client::connection::unix: connecting to service at "/var/run/lactd.sock"
Gdk-Message: 21:43:21.885: Error 71 (Protocol error) dispatching to Wayland display.
```

Run `GSK_RENDERER=opengl lact gui` - application starts

## Notify maintainers

@figsoda 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361216
