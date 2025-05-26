From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit-kde-agent-1: failed to run on `pkexec`
Date: Mon, 26 May 2025 07:36:22 +0000
Message-ID: <411040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411040
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when running `pkexec pwd`, polkit-kde-agent-1 fails.

### Steps to reproduce

1. run `polkit-kde-authentication-agent-1`
2. run `pkexec pwd`

### Expected behaviour

the polkit agent prompt should appear

### Screenshots

_No response_

### Relevant log output
```console
New PolkitAgentListener  0x3043d840
Adding new listener  PolkitQt1::Agent::Listener(0x30443670) for  0x3043d840
Listener online
Authentication agent result: true
Listener adapter polkit_qt_listener_initiate_authentication
GSimpleAsyncResult: 0x3047e310
polkit_qt_listener_initiate_authentication callback for  0x3043d840
Initiating authentication
Action description has been found
QQmlApplicationEngine failed to load component
qrc:/qml/QuickAuthDialog.qml:11:1: module "org.kde.kirigami" is not installed
KCrash: appFilePath points to nullptr!
KCrash: Application '<unknown>' crashing... crashRecursionCounter = 2
fish: Job 1, '/nix/store/kbsc6pjrpdm9w4iy7djz…' terminated by signal SIGSEGV (Address boundary error)
```
### Additional context

i have tested with `polkit_gnome` and the prompt appears

### System metadata
``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/411040
