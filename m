From: "Moon-Clip" <Moon-Clip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: FontAsset.cs and Liberation Sans Do Not Exist
Date: Sun, 01 Jun 2025 01:48:15 +0000
Message-ID: <412803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412803
X-GitHub-Login: Moon-Clip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Many UI's in Unity load partially, or not at all due to the failure to load Liberation Sans. In cases such as the asset store, this prevents the loading of most the UI, rendering it unusable. This bug is reproducible with with assets that load game UI as well. Produces an error in the console with the text "Unable to find a font file with the specified Family Name [Liberation Sans] and Style [Regular]. UnityEngine.GUIUtility:ProcessEvent (int,intptr,bool&) (at /home/bokken/build/output/unity/unity/Modules?IMGUI/GUIUtility.cs:2003)", and double clicking this error produces a pop up with the error "/home/bokken/build/output/unity/unity/Modules/TextCoreTextEngine/Managed/FontAsset.cs does not exist.". The console error reoccurs every time an affected UI element is moused over. 

### Steps to reproduce

(KDE Plasma 6.3.5, Nvidia Proprietary Drivers, x86)

1. Download and install editor version 2022.3.22f1 through the "Installs" menu.
2. Use this editor version to create a new project.
3. Attempt to open the Asset Store through the Window drop down in the top toolbar. The Asset Store will appear similar to the attached image.

### Expected behaviour

Asset Store and font-dependent UI should load and display all UI elements.

### Screenshots

Console entry:
![Image](https://github.com/user-attachments/assets/a3a46691-62bd-44d5-ab80-1484e862ae79)

Popup created by double-clicking console entry:
![Image](https://github.com/user-attachments/assets/a6a16b99-9ab6-4560-923b-f185054a1327)

The Asset Store appears as this while affected by this bug:
![Image](https://github.com/user-attachments/assets/5cdce10c-4c60-4763-93ab-cea9a883ec38)

### Relevant log output

```console

```

### Additional context

- This bug occurs even if the Liberation Sans font is installed on the system.
- There is indeed no folder named "bokken" under the main /home directory. To clarify, this is not my username.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250526.7848cd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixpkgs-unstable"`
 - channels(moonclip): `""`
 - nixpkgs: `/nix/store/2d4cws3k4ypb9kvln8qh8ikpd5j5r89l-source`

### Notify maintainers

@tesq0 
@huantianad 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412803
