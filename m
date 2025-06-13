From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waypipe: vulkan application crashes
Date: Fri, 13 Jun 2025 17:17:24 +0000
Message-ID: <416495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416495
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Can't start applications with waypipe that use the vulkan renderer.

### Steps to reproduce

1. Make ssh connection with waypipe and start an program such as alacritty (can also reproduce with firefox or imv)
  `waypipe ssh 192.168.0.25 alacritty`.
2. App crashes.

### Expected behaviour

App starts without error.

### Screenshots

_No response_

### Relevant log output

```console
❮ waypipe ssh 192.168.0.25 alacritty
(kazimazi@192.168.0.25) Password:
[51.539585 ERR waypipe-client(196098) dmabuf.rs:1291] Failed to find a Vulkan physical device with device id 57857, or it does not meet all requirements.

thread 'main' panicked at src/mainloop.rs:1033:14:
Vulkan device existence should already have been checked
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Io error: Broken pipewarning: queue "mesa egl display queue" 0x55839dc53600 destroyed while proxies still attached:
 (os error 32  zwp_linux_dmabuf_feedback_v1#31 still attached
)
Io error: Broken pipe (os error 32)
Error: Error { raw_code: Some(12289), raw_os_message: None, kind: InitializationFailed }
```

Logs with `--debug` flag:

[waypipe.log](https://github.com/user-attachments/files/20730401/waypipe.log)

### Additional context

My waypipe version:
```
❯ waypipe --version
waypipe 0.10.4
features:
  lz4: true
  zstd: true
  dmabuf: true
  video: true
```

Saw a similar issue raised in upstream issues not sure if connected, or the same: https://gitlab.freedesktop.org/mstoeckl/waypipe/-/issues/133

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`

### Notify maintainers

@Mic92 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416495
