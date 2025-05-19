From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MidiMonster: Midi only works above certain velocities
Date: Mon, 19 May 2025 02:02:40 +0000
Message-ID: <408571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408571
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm using evdev to convert button presses on my Launchpad into keyboard presses. Only when I hit a pad over 110 velocity does it register and convert. Anything below does not work.

### Steps to reproduce

Implement basic script
```
[midi drumpad_input]
read = "Launchpad Pro MK3"

[evdev keyboard_output]
output = "/dev/uinput"

[map]
drumpad_input.ch0.note49 > keyboard_output.EV_KEY.KEY_A
drumpad_input.ch0.note50 > keyboard_output.EV_KEY.KEY_S
drumpad_input.ch0.note51 > keyboard_output.EV_KEY.KEY_D
drumpad_input.ch0.note80 > keyboard_output.EV_KEY.KEY_J
drumpad_input.ch0.note81 > keyboard_output.EV_KEY.KEY_K
drumpad_input.ch0.note82 > keyboard_output.EV_KEY.KEY_L
```
run with ```midimonster ~/midimonster.cfg```

Hit one of the mapped pads

### Expected behaviour

Anytime I hit a button hard enough for ```aseqdump``` to show it's sending midi information for midimonster to translate the data. Not only when I hit the button hard. If the button lights up from me pressing it, it should give me a keyboard stroke.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.77-rt50, NixOS, 25.05 (Warbler), 25.05.git.e06158e58M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/zkgiilfxrjcsznlsgy3lwiz8xwg22ibm-nixos/nixos`

### Notify maintainers

@keldu  I'm not sure if this is a nix specific issue or because the package is old, but I checked their github and I don't see an issue there for this, so I figured I would try here first. 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408571
