From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binaries built from nixpkgs can't access local network outside of GUI or SSH sessions on macOS 15
Date: Sun, 19 Jan 2025 14:22:08 +0000
Message-ID: <375072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375072
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

#### Background
I have a script called "nve" that I use in SSH sessions, which allows me to run a remote Neovim instance to which a local Neovide (Neovim UI frontend) is attached. It:

1. Starts a headless nvim process that listens on a UNIX domain socket
2. Uses autossh to forward the socket over to the SSH client host. The autossh process is forked into the background.
3. SSHs into the client's hosts to launch Neovide (Neovide also forks into the background).

Since I updated to macOS 15, my local Neovide window becomes unresponsive once I exit the SSH session from which I launched the script. This used to work fine in the past.

Note 1: SSH remote and client hosts are both on the same _local_ network.
Note 2: I was using the autossh and ssh binaries from nixpkgs here. Once I switched to the `/usr/bin/ssh` provided by macOS, the issues resolved, more on that below.

#### The problem

macOS 15 ("Sequoia") introduced a new feature called "Local Network Privacy" (LNP). AFAIK, it cannot be disabled.
The idea is that applications cannot access the local network without explicit consent from the user (or Apple).

Apple has released a Technote describing the restrictions LNP enforces, and how binaries on macOS can get the permissions: https://developer.apple.com/documentation/technotes/tn3179-understanding-local-network-privacy#macOS-considerations

Regarding CLI tools, it states:

>macOS automatically allows local network access by:
>- Any daemon started by launchd
>- Any program running as root
>- Command-line tools run from Terminal or over SSH, including any child processes they spawn

This explains why SSH works normally in GUI Terminal sessions and SSH sessions (when the nve script is launched); but it also suggests that any background processes launched from such a session will lose access to the local network once the session exits.
In fact, after I fixed the SSH forwarding, Neovim itself would still lose access the local network once I closed the parent SSH session.
**So this bug probably affects all binaries built from nixpkgs running on macOS**.

I also tried launching the SSH process that does the socket forwarding via a launchd agent (macOS equivalent to systemd user unit). But as it turns out, launchd agents are also restricted by LNP (unlike launchd daemons, which run system wide). From the Technote:

> If you ship a launchd agent that’s not installed using SMAppService, make macOS aware of the responsible code by setting the AssociatedBundleIdentifiers property in your launchd property list. See the launchd.plist man page for details. For information on how to access that documentation, see [Reading UNIX Manual Pages](https://developer.apple.com/documentation/os/reading-unix-manual-pages).

I tried to add the BundleIdentifier of some Terminal App I'm using (kitty), but that didn't work (as I expected). I assume that CLI tools and helper binaries would have to be signed by the same developer.

But the Technote also adds:

> Most standalone executables—that is, executables that aren’t the main executable for a bundle—don’t need the doc://com.apple.documentation/documentation/bundleresources/information_property_list/nslocalnetworkusagedescription property because they’re either:
> - Automatically allowed local network access, for example, daemons and command-line tools
> - Have an app that acts as their responsible code, for example, a helper tool

The first point is interesting, but it's not very clear.
By a very literal reading, the SSH binary should be allowed local network access, because it's a command-line tool. But the Technote doesn't explain how command-line tools would be reliably identified as such, and whether there are any further requirements, such as codesigning.
Or maybe, the worst case scenario, the first point only applies to command-line tools provided by (and signed by) Apple.

In any case, as I suspected, the `/usr/bin/ssh` provided by macOS has local network access as a launchd agent and as a background processes forked from a SSH session that was terminated; while the ssh binary from nixpkgs does not in either case.

### Steps to reproduce

Run any binary built by Nix, either:
- in a launchd agent, or
- as a background process in a SSH session (`<command> &!`), and terminate the SSH session

### Expected behaviour

Binaries built by Nix have access to the local network outside of GUI/SSH sessions

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - channels(edwin): `"darwin"`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375072
