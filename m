From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 02 Nov 2023 19:25:01 +0000
Message-ID: <265056.c1791418968@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#issuecomment-1791418968
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265056` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mouse-actions

I got it to run after changing `cargoHash` but it crashes for me. Don't know how we usually handle groups in nixpkgs.
```rust
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args] Grab Error: IoError(
        Os {
            code: 13,
            kind: PermissionDenied,
            message: "Permission denied",
        },
    )
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args] The user must be in the file group of /dev/input files, usually 'input' or 'plugdev' :
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args]   $ sudo usermod -a -G input $USER
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args]   $ sudo usermod -a -G plugdev $USER
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args]   $ sudo tee /etc/udev/rules.d/80-mouse-actions.rules <<<'KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"'
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args] Then restart to apply this user modifications.
[2023-11-02T19:16:00Z ERROR mouse_actions::process_args] See https://github.com/jersou/mouse-actions#requirement-
```
