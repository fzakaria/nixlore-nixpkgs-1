From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: Broken media playback
Date: Fri, 14 Mar 2025 12:43:44 +0000
Message-ID: <389803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389803
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Multimedia playback stops working, I notice it mainly when Firefox stops playing Youtube videos.

Below is an error I see in systemd journal. Trying to kill `pipewire`, be it through sending it `SIGKILL` or calling `systemctl --user restart pipewire.service` doesn't work, the process doesn't quit.

Tools like `pavucontrol` don't connect to pipewire, instead I see "Establishing connection to PulseAudio. Please wait..." message.

### Steps to reproduce

I'm unable to point to a specific reproducing scenario.

### Expected behaviour

Pipewire should stay responsive.

### Screenshots

_No response_

### Relevant log output
```console
kernel: INFO: task pipewire:4316 blocked for more than 614 seconds.
kernel:       Tainted: G        W          6.13.6 #1-NixOS
kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
kernel: task:pipewire        state:D stack:0     pid:4316  tgid:4316  ppid:3698   flags:0x00004002
kernel: Call Trace:
kernel:  <TASK>
kernel:  __schedule+0x426/0x12d0
kernel:  ? xhci_urb_dequeue+0x187/0x5b0 [xhci_hcd]
kernel:  schedule+0x27/0xf0
kernel:  usb_kill_urb.part.0+0xa1/0xe0
kernel:  ? __pfx_autoremove_wake_function+0x10/0x10
kernel:  usb_hcd_flush_endpoint+0xb8/0x1a0
kernel:  usb_disable_endpoint+0x56/0xc0
kernel:  usb_set_interface+0x90/0x380
kernel:  endpoint_set_interface+0x44/0x100 [snd_usb_audio]
kernel:  snd_usb_endpoint_close+0xfc/0x110 [snd_usb_audio]
kernel:  snd_usb_hw_free+0xab/0xe0 [snd_usb_audio]
kernel:  snd_pcm_common_ioctl+0xf83/0x1550 [snd_pcm]
kernel:  ? srso_alias_return_thunk+0x5/0xfbef5
kernel:  ? ioctl_has_perm.constprop.0.isra.0+0xd6/0x140
kernel:  snd_pcm_ioctl+0x2b/0x50 [snd_pcm]
kernel:  __x64_sys_ioctl+0xa0/0xe0
kernel:  do_syscall_64+0xb7/0x210
kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
kernel: RIP: 0033:0x7fe79a91684f
kernel: RSP: 002b:00007ffef29c1030 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
kernel: RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007fe79a91684f
kernel: RDX: 0000000000000000 RSI: 0000000000004112 RDI: 000000000000006e
kernel: RBP: 000055a842cd41b0 R08: 0000000000000000 R09: 0000000000000000
kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 000000000000006e
kernel: R13: 000055a842940020 R14: 00007fe7919f4220 R15: 0000000000000000
kernel:  </TASK>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers

@K900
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389803
