From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wireplumber: Wireplumber doesn't work correctly without `share/wireplumber` linked into `/run/current-system/sw`
Date: Sat, 15 Mar 2025 09:10:18 +0000
Message-ID: <390071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390071
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Wireplumber does not work correctly when `share/wireplumber` is not linked into `/run/current-system/sw`. As per #47173, a lot of DEs link `share` entirely, even though they shouldn't, and that can cover up this issue, but ultimately it is wireplumber's job to link in the files it needs to find there. If it doesn't, then wireplumber users will be impacted whenever they aren't using modules like those of the DEs mentioned in that issue.

Regarding what I mean by "wireplumber does not work correctly", the specific symptom I noticed was a difference between one machine with GDM/Gnome, and another machine with swaywm and nothing like GDM/Gnome. They had identical bluetooth- and pipewire-related configuration and the same nixpkgs versions, and yet: 
- **AVRCP volume control of my bluetooth headphones only worked on the machine with GDM/Gnome**. On the other one, it did not work at all; it was like in the old days (before pipewire had support for bluetooth hardware volume), where pipewire's (software) volume and the bluetooth headphones' (hardware) volume were two independent quantities to be adjusted separately.

It turned out that the difference between the machines was that on the system that worked, something (presumably Gnome) caused `/run/current-system/sw/share/wireplumber` to point to `/nix/store/3ybxqf1f6q6my66vc3gc141s5ah507rh-wireplumber-0.5.8/share/wireplumber`, but on the system that didn't work (the one with sway but no Gnome) `/run/current-system/sw/share/wireplumber` didn't exist, even though `/nix/store/3ybxqf1f6q6my66vc3gc141s5ah507rh-wireplumber-0.5.8/share/wireplumber` did.

Frankly, I'm surprised that AVRCP volume control is the first (and so far only) symptom that I noticed. I would expect wireplumber to "fail to start" if it can't find its configuration, looking at the [upstream docs](https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/modifying_configuration.html).

### Steps to reproduce

1. Get a system using pipewire and wireplumber but without big DEs like Gnome (or other modules of the kind described in [#47173](https://github.com/NixOS/nixpkgs/issues/47173)&mdash;you'll know if your system is set up to reproduce this issue if `/run/current-system/sw/share/wireplumber` doesn't exist). 
2. Start playing some audio through some bluetooth headphones and adjust the volume up or down on the headphones using their buttons.
3. Notice that the volume of pipewire's output for the headphones does not change to match, even though it should for modern versions of pipewire. (Pipewire 0.3.26 from April 2021 added support for this, and IIRC enabling this feature became the default not long after that.)
4. (optional) Add the following to the system configuration, reboot, and observe that the problem has disappeared.
   ```nix
   environment.pathsToLink = [
     "/share/wireplumber"
   ];
   ```

### Expected behaviour

Wireplumber should work normally, regardless of whether or not unrelated modules like Gnome are in use.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Until this is fixed, a workaround is to add the following to the system configuration:
```nix
environment.pathsToLink = [
  "/share/wireplumber"
];
```

The correct fix may be to have code very much like that in the wireplumber module. Alternatively, [a comment](https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-424861061) by jtojnar in the aforementioned issue suggests that maybe wireplumber should be modified so that it looks for the files it needs in its store path directly, rather than searching under `/run/current-system/sw`. In that case, it may be necessary to make the change in the wireplumber *package* rather than the *module*; I'm not sure because I don't know what such a change would look like.

### System metadata

I'm using flakes and I don't think the output from the command requested by the issue template is correct. I'm on nixpkgs version 6607cf789e5.

### Notify maintainers

@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390071
