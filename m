From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After update to 23.11 audio input exhibits weird behaviour
Date: Tue, 19 Dec 2023 15:16:25 +0000
Message-ID: <275431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275431
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the update to 23.11 my audio input device (USB Microphone) seemingly stopped working. I still see it as an input device, but my applications are getting no sound.

I can record sound with `arecord` but neither the gnome settings sound panel shows sound nor does Discord pick up any sound. I get it working temporarily when I use `pavucontrol` while running Discord in the audio settings tab so it's actually recording audio and then switching between the different input devices and settling on the one it started with (see screenshot below).

It then keeps working in Discord as long as I don't close the discord settings (or switch audio input devices in the gnome settings). So my guess as long as it's recording on that channel everything's fine but as soon as I switch away it can't establish the one as default or sth?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to NixOS 23.11
2. Open Gnome Settings
3. Navigate to Sound
4. Watch for the indicator near the input panel to move when talking into the microphone

### Expected behavior
As it was in 23.05 I'd expect the microphone to receive audio input by default as soon as it's used. It really was hassle free.

### Screenshots
![pavucontrol showing the Recording tab](https://github.com/NixOS/nixpkgs/assets/33257997/c8f07022-9be9-4782-8e52-d67f4fca55ea)

### Additional context
```sh
<user>@nixos ~> arecord -l
**** List of CAPTURE Hardware Devices ****
card 0: PCH [HDA Intel PCH], device 0: ALC892 Analog [ALC892 Analog]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: PCH [HDA Intel PCH], device 2: ALC892 Alt Analog [ALC892 Alt Analog]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 2: MICROPHONE [USB MICROPHONE], device 0: USB Audio [USB Audio]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
```
```sh
<user>@nixos ~> arecord --duration=5 --format=dat --device=hw:2,0 test-mic.wav
Recording WAVE 'test-mic.wav' : Signed 16 bit Little Endian, Rate 48000 Hz, Stereo
```
### Notify maintainers

### Metadata
I've got a NixOS configuration using flakes so afaict it shouldn't matter which channels I have.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231217.1e2e384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(<user>): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I've got a little bit of config for pipewire in my config:
```nix
environment.etc = {
  "pipewire/pipewire.conf.d/pipewire.conf" = {
	  text = ''
		  context.properties = {
         default.clock.allowed-rates = [ 44100 48000 88200 96000 128000 192000 ]
         default.clock.rate = 192000
		  }
	  '';
  };
};
```
Other than that I'm pretty much on default sound settings I think from the base installation:
```nix
  # Enable sound with pipewire.
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275431
