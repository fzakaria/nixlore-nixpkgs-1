From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: limesurvey: tries to upload files to nix-store
Date: Thu, 13 Mar 2025 17:45:13 +0000
Message-ID: <389568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389568
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When trying to upload a file, limesurvey tries to save to the nix-store. A popup with a failure notice is printed:

> Incorrect permissions in your /nix/store/9vczr4wy3d910w3x2jxhqb7157sdnd00-limesurvey-6.6.5+240924/share/limesurvey/upload/surveys/redacted/images/ folder.

### Steps to reproduce

1. Install limesurvey using the module with default values
2. Try to upload a file
3. Upload fails

### Expected behaviour

Uploading works and using $cfg.stateDir

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Even if you set `services.limesurvey.config.config.uploaddir = "/var/lib/limesurvey/upload";` this location won't be used. This is because of [limesurvey using](https://github.com/LimeSurvey/LimeSurvey/blob/master/application/config/config-defaults.php#L43) PHP's `getwcd()`:

```php
$config['rootdir'] = getcwd(); //dirname(__FILE__); // This is the physical disk location for your limesurvey installation. Normally you don't have to touch this setting.
```

Later `$config['rootdir']` is used to set the `$config['uploaddir']` variable:

```php
$config['uploaddir']                = $config['rootdir'] . DIRECTORY_SEPARATOR . "upload";
```

I currently have a hackish and ugly workaround by overriding the package's `installPhase` and adding these lines:

```bash
sed -i $out/share/limesurvey/application/config/config-defaults.php \
    -e "737s@.*@\$config['uploaddir'] = '/var/lib/limesurvey/upload';@g"
```

Note: There's probably more to change. Maybe `$config['tempdir']` and `$config['imagedir'] ` also need these overrides. Any input is welcome, I'll try to do a PR myself, when I get to it.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.81, NixOS, 24.11 (Vicuna), 24.11.715458.52e3095f6d81`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/fxig6y21dnlp2x9csla6881rzx3c0c4m-nixos-24.11/nixos`
```

### Notify maintainers

@offlinehacker @wegank @LeSuisse (hightlighting the latter both because of changes made to the module, thanks for your work!)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389568
