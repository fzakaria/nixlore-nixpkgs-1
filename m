From: "phucisstupid" <phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug Report: Freetube Not Available on aarch64-apple-darwin
Date: Thu, 13 Mar 2025 05:35:09 +0000
Message-ID: <389434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389434
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

## Description
When attempting to install `freetube-0.23.2` on `aarch64-apple-darwin`, Nix refuses to evaluate the package due to platform incompatibility.

## Error Message
```
error: Package ‘freetube-0.23.2’ in /nix/store/5bshdizjcs9agk532fy4373kl7gbn9cr-source/pkgs/by-name/fr/freetube/package.nix:104 is not available on the requested hostPlatform:
  hostPlatform.config = "aarch64-apple-darwin"
  package.meta.platforms = [
    "x86_64-darwin"
    "x86_64-linux"
    "armv7l-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ]
  package.meta.badPlatforms = [
    {
      kernel = {
        families = {
          darwin = {
            _type = "exec-format";
            name = "darwin";
          };
        };
      };
    }
  ]
, refusing to evaluate.
```


## Steps to Reproduce
1. Run the following command on `aarch64-apple-darwin`:
   ```sh
   nix build nixpkgs#freetube
   ```
2. Observe the error message stating that the package is not available.

## Workarounds
### Temporary Override
You can use an environment variable to temporarily allow unsupported packages:
```sh
export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
nix build nixpkgs#freetube --impure
```
### Persistent Override
- For `nixos-rebuild`, add the following to your `configuration.nix`:
  ```nix
  { nixpkgs.config.allowUnsupportedSystem = true; }
  ```
- For `nix-env`, `nix-build`, `nix-shell`, or any other Nix command, add this to `~/.config/nixpkgs/config.nix`:
  ```nix
  { allowUnsupportedSystem = true; }
  ```


## Additional Information
- **System Info:** `aarch64-apple-darwin`
- **Nixpkgs Commit:** (please specify if possible)
- **Relevant Logs:** (if applicable)

## Suggested Fix
Review the package's `meta.platforms` and `meta.badPlatforms` settings to determine if `aarch64-apple-darwin` should be supported or if additional dependencies are required for compatibility.

## References
- [Nixpkgs Contribution Guide](https://nixos.org/manual/nixpkgs/stable/#chap-contributing)
- [NixOS Discourse](https://discourse.nixos.org/)



### Expected behaviour

Freetube should build and run on `aarch64-apple-darwin` or provide a clear reason why it is explicitly marked as unsupported.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5bshdizjcs9agk532fy4373kl7gbn9cr-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389434
