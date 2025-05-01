From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mythtv: Metadata lookup scripts not provided
Date: Thu, 01 May 2025 21:33:49 +0000
Message-ID: <403460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403460
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Metadata lookup seems to be enabled by default, but I can't find `ttvdb4.py`, `tvmaze.py`, `tmdb3.py` in the nixos package.

My underrstanding is this is why mythmetadatalookup reports `Movie grabber not functional`.

I would expect to see the scripts under this directory, in a directory called "Movie" ([reference](https://forum.mythtv.org/viewtopic.php?p=13914)).

```
[mythtv-backend@minithink:~]$ ls -l /nix/store/ki7xqspcbf2xv06pn5c1xl90rspkqyk2-mythtv-34.0/share/mythtv/metadata
total 4
dr-xr-xr-x 5 root root 4096 Jan  1  1970 Music
```

### Steps to reproduce

Look for the above scripts.

### Expected behaviour

Scripts should be provided

### Screenshots

_No response_

### Relevant log output

```console
[mythtv-backend@minithink:~]$ mythmetadatalookup --refresh-all-rules
2025-05-02 07:29:48.706955 C  mythmetadatalookup version: tag: v34.0 [v34.0-d941a6d21ac] www.mythtv.org
2025-05-02 07:29:48.706961 C  Qt version: compile: 5.15.15, runtime: 5.15.15
2025-05-02 07:29:48.706981 I  NixOS 24.11 (Vicuna) (x86_64)
2025-05-02 07:29:48.706982 N  Enabled verbose msgs:  general
2025-05-02 07:29:48.706985 N  Setting Log Level to LOG_INFO
2025-05-02 07:29:48.717269 I  Added logging to the console
2025-05-02 07:29:48.717509 I  Setup Interrupt handler
2025-05-02 07:29:48.717513 I  Setup Terminated handler
2025-05-02 07:29:48.717516 I  Setup Segmentation fault handler
2025-05-02 07:29:48.717519 I  Setup Aborted handler
2025-05-02 07:29:48.717523 I  Setup Floating point exception handler
2025-05-02 07:29:48.717526 I  Setup Illegal instruction handler
2025-05-02 07:29:48.717528 I  Setup Bus error handler
2025-05-02 07:29:48.717533 I  Setup Real-time signal 0 handler
2025-05-02 07:29:48.717536 I  Setup Hangup handler
2025-05-02 07:29:48.717612 N  Using runtime prefix = /nix/store/ki7xqspcbf2xv06pn5c1xl90rspkqyk2-mythtv-34.0
2025-05-02 07:29:48.717614 N  Using configuration directory = /home/mythtv-backend/.mythtv
2025-05-02 07:29:48.717715 I  Assumed character encoding: en_AU.UTF-8
2025-05-02 07:29:48.717875 I  Empty LocalHostName. This is typical.
2025-05-02 07:29:48.717892 I  Using a profile name of: 'minithink' (Usually the same as this host's name.)
2025-05-02 07:29:48.717982 I  Start up testing connections. DB localhost, BE , attempt 0, status dbAwake, Delay: 2000
2025-05-02 07:29:49.730101 N  Setting QT default locale to en_AU
2025-05-02 07:29:49.730106 I  Current locale en_AU
2025-05-02 07:29:49.730140 E  No locale defaults file for en_AU, skipping
2025-05-02 07:29:49.738513 E  PowerDBus: No UPower interface. Unable to monitor battery state
2025-05-02 07:29:49.785778 I  Power: On AC power
2025-05-02 07:29:49.785784 I  Power: Supported actions: None
2025-05-02 07:29:49.786771 I  Loading en_gb translation for module mythfrontend
2025-05-02 07:29:49.787361 I  Testing grabbers and metadata sites for functionality...
2025-05-02 07:29:49.788106 I  Starting process manager
2025-05-02 07:29:49.788133 I  Starting process signal handler
2025-05-02 07:29:49.788154 I  Starting IO manager (read)
2025-05-02 07:29:49.789376 I  Starting IO manager (write)
2025-05-02 07:29:49.888532 I  Movie grabber not functional.  Aborting this run.
2025-05-02 07:29:49.888591 I  PowerDBus: Closing interfaces
2025-05-02 07:29:49.889074 I  Exiting
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/403460
