From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: speechd: newest version hardcodes /bin/bash for sd_generic/GenericExecuteSynth
Date: Tue, 20 May 2025 23:28:04 +0000
Message-ID: <409229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409229
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

custom speech-dispatcher modules silently fail because the latest speechd version seems to hardcode /bin/bash usage in sd_generic modules, rendering the package unusable for custom modules without `services.envfs.enable = true;`.

### Steps to reproduce

1. enable speechd
2. add a custom module, i;e piper using `GenericExecuteSynth`
3. ensure the module has debugging enabled via `Debug 0 `
4. attempt to use the voice and check the relevant log file, i;e for a piper config `/run/user/1000/speech-dispatcher/log/piper.log`


### Expected behaviour

The newly installed voice is used as expected

### Screenshots

![Image](https://github.com/user-attachments/assets/5dd685bb-7e9b-4162-ae53-d158219cc35f)
(full log below)

### Relevant log output

[piper.log](https://github.com/user-attachments/files/20357961/piper.log)

```console
example piper config (replace path):

Debug 0
GenericExecuteSynth "echo \'$DATA\' |   piper --model /home/soup/.local/share/com.mikeasoft.pied/models/en_US-lessac-high.onnx --output-raw | paplay --raw --channels 1 --rate 22050;"
GenericRateAdd 1
GenericPitchAdd 1
GenericVolumeAdd 1
GenericRateMultiply 1
GenericPitchMultiply 1000
GenericLanguage "en" "en-US" "utf-8"
AddVoice "en_US" "MALE1" "Piper"

example speechd config

efaultLanguage en
SymbolsPreproc "char"
SymbolsPreprocFile "gender-neutral.dic"
SymbolsPreprocFile "font-variants.dic"
SymbolsPreprocFile "symbols.dic"
SymbolsPreprocFile "emojis.dic"
SymbolsPreprocFile "orca.dic"
SymbolsPreprocFile "orca-chars.dic"
AddModule "piper" "sd_generic" "piper.conf"
DefaultModule "piper"
LanguageDefaultModule "en" "piper"
LanguageDefaultModule "en-US" "piper"
Include "clients/*.conf"
```

### Additional context

this seems to be an issue with the latest speechd update as seen in the logs regarding "missing /bin/bash", but nixpkgs should patch this downstream.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.11 (Xantusia), 25.11pre802366.292fa7d4f651`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vxgvkqagqdy0nr1dgsl8zr10c2j27g66-nixos/nixos`


### Notify maintainers


@berce  @jtojnar 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/409229
