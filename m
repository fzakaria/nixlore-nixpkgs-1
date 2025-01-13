From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password cli stuck on read
Date: Mon, 13 Jan 2025 11:30:04 +0000
Message-ID: <373415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373415
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The 1password cli seems to get stuck when running `op read op://a/b/c`.
It seems to communicate with the 1password gui, but the gui doesn't pop up any password/biometrics prompt window. I confirmed it does communicate with the 1password gui, as I do see the following logs from the gui when I run the above `op` command:

```
INFO  2025-01-13T11:04:43.350+00:00 runtime-worker(ThreadId(30)) [1P:native-messaging/op-native-core-integration/src/lib.rs:372] Extension connecting.
INFO  2025-01-13T11:04:43.350+00:00 runtime-worker(ThreadId(30)) [1P:native-messaging/op-native-core-integration/src/lib.rs:374] Extension connection accepted.
INFO  2025-01-13T11:04:43.363+00:00 runtime-worker(ThreadId(141)) [1P:foundation/op-system-auth/src/lib.rs:326] Biometry is available for 1 or more accounts
```

After a while it shows the following log:

```
ERROR 2025-01-13T11:04:58.422+00:00 runtime-worker(ThreadId(23)) [1P:native-messaging/op-native-core-integration/src/connection_handler.rs:82] message from b5x was None: EndConnection
ERROR 2025-01-13T11:04:58.422+00:00 runtime-worker(ThreadId(23)) [1P:native-messaging/op-native-core-integration/src/connection_handler.rs:47] Dropping connection with b5x due to error handling incoming message: EndConnection
```

I this this might be related to authentication timeout (when you wait too long to enter your password).

## Steps to reproduce

Start the 1password gui:

```
1password &
```

Try to read anything using the cli:

```
op read op://a/b/c
```

## Expected behavior

```
op read op://a/b/c
```

Should result in a password prompt in the 1password gui.

## Additional context

This used to work until recently.

I've also mailed 1password for ways to debug this further.

## Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - nixpkgs: `/run/current-system/nixpkgs`
```

## Notify maintainers

~I'm somewhat unsure this problem is related to the GUI or the CLI. The CLI does (seem to) communicate correctly with the GUI, but the GUI just doesn't show any authorize prompt.~ This is a problem with 1password GUI. The version of 1password CLI doesn't seem to affect things. I'll mention the GUI maintainers here:

GUI:
@khaneliman
@timstott
@savannidgerinel
@sebtm

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373415
