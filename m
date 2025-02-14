From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: absolute path of config file is not being escaped
Date: Fri, 14 Feb 2025 20:18:11 +0000
Message-ID: <382133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382133
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

if you have special characters in the path to the container configuration you'll get a syntax error for the containers configuration.nix.

What needs to be done is to simply use nix string interpolation in the writeNixOSConfig function to escape the path. i.e. changing line 166-169 of `branch nixos-24.11: nixpkgs/pkgs/by-name/ni/nixos-container/nixos-container.pl` from

```
    } elsif ($configFile) {
        my $resolvedFile = abs_path($configFile);
        $localExtraConfig = "imports = [ $resolvedFile ];"
    }
```

to

```
    } elsif ($configFile) {
        my $resolvedFile = abs_path($configFile);
        $localExtraConfig = "imports = [ /\${''${resolvedFile}''} ];"
    }
```

note that this does not cover the special case of having multiple consecutive apostrophes in the path... feel free to improve, I don't know perl programming much.



### Steps to reproduce

have special characters in the path to the container's config and run `nixos-container update` or similar...

### Expected behaviour

the path should be escaped

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

that is unnecessary...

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
GitHub: https://github.com/NixOS/nixpkgs/issues/382133
