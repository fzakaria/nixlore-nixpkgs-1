From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-ge-bin: cannot use with lutris due to not being able to add to env
Date: Sun, 09 Mar 2025 11:16:52 +0000
Message-ID: <388413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388413
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Previously I had used wine-ge and wine-tkg in a similar manner, and I wanted to do the same for proton-ge so that I could access it through lutris and heroic launcher. So I set it up like this:

```
    xdg = {
      dataFile = {
        "lutris/runners/proton/proton-ge" = {
          source = pkgs.proton-ge-bin;
        };
      };
    };
```

which as expected left a text file saying this isn't the intended method to use it.
I do also have the package added to extraCompatTools, its just that lutris and heroic can't detect it like that for some reason, so I wanted it set up like this so that they could. (heroic also checks the lutris runners directories so it would work there too)

Is there any way to override this behaviour and just allow it to be used outside of extraCompatTools? Or is there some issue which prevents us from doing so?

I can confirm that this method of installing it SHOULD theoretically work. Grabbing proton-ge from the github, and extracting it there does work fine, with it being detected successfully. 

![Image](https://github.com/user-attachments/assets/3527803d-4b7c-4099-9595-651f7e03dce6)

### Steps to reproduce

1. Add proton-ge like shown above
2. Rebuild, and navigate to that directory where it should be located
3. Instead see a text file warning you that it shouldn't be installed into environments.

### Expected behaviour

The proton-ge-bin files should be located there and available for use by lutris and heroic as a valid runner.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`

### Notify maintainers

@NotAShelf @Scrumplex @Shawn8901 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388413
