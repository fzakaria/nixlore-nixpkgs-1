From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: Speech to text not working because missing Python
Date: Mon, 23 Jun 2025 17:39:17 +0000
Message-ID: <419330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419330
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I can't install a speech recognition model.

When trying to install a speech model, it freezes on "Checking available models":

![Image](https://github.com/user-attachments/assets/2d79796d-03ed-41cd-a50b-29d5a38ceee0)

When clicking on "Install", it gives "cannot find system python".

![Image](https://github.com/user-attachments/assets/2543603c-f1c4-4517-a363-74b2bef8ac81)


---
Also, it's struggling to infer what Cuda version to use for speech recognition, probably because the Cuda version on 25.05 (12.8) is higher  than the highest version it knows:

![Image](https://github.com/user-attachments/assets/f46aa13a-ac33-4d61-a5b2-2b8e869facef)

But that is probably a different issue...
NVENC does work properly when rendering.

### Steps to reproduce

I open `kdePackages.kdenlive` with:
```nix
{
  cudaSupport = true;
  cudnnSupport = true;
}
```
nixpkgs options set to make GPU rendering available.

Nixpkgs revision: `5f4f306bea96741f1588ea4f450b2a2e29f42b98`

### Expected behaviour

Speech recognition works

### Screenshots

_No response_

### Relevant log output
The attempt to download a model gives:
```console
Python venv binary folder "venv/bin/" does not exist in "/home/ten/.local/share/kdenlive"
::::: FOUND PYTHON EXECS:  "" ""
++++++ 

CHECKING PYTHON PATH FROM:  "/home/ten/.local/share/kdenlive" , FOLDER:  "venv/bin/" , FORCING INSTALL:  false
setup error for script:  "whisper/whisperquery.py"
```

while a click on "Install" gives:
```console
CHECKING PYTHON PATH FROM:  "/home/ten/.local/share/kdenlive" , FOLDER:  "venv/bin/" , FORCING INSTALL:  true
```

### Additional context

It seems that it needs to be able to find Python and maybe other relevant libs ("install plugin to use") in its path at runtime.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250613.5f4f306`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/4526ywn6bdcp8fi4b5fzq6311sgh0y0q-source`

### Notify maintainers

@K900

Sorry if this is not the most accurate tag. You show up both in maintainers list and in commits on the package file.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419330
