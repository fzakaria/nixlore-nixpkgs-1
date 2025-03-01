From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: error while loading secretFile
Date: Sat, 01 Mar 2025 14:41:25 +0000
Message-ID: <386112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386112
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running a Nextcloud instance with an agenix-managed `secretFile`, I regularly get the error:

```
Warning: file_get_contents(/run/agenix/ncsecretsettings): Failed to open stream: No such file or directory in /nix/store/di0i9qp63hh8sqqx8gx4czjvn2vqjjg3-nextcloud-config.php on line 7

Warning: http_response_code(): Cannot set response code - headers already sent (output started at /nix/store/di0i9qp63hh8sqqx8gx4czjvn2vqjjg3-nextcloud-config.php:7) in /nix/store/r5zcbngx137ilr16rsrblrnchi3v3mdf-nextcloud-30.0.2/lib/base.php on line 578
Cannot decode /run/agenix/ncsecretsettings, because: Syntax errorr
```

The code associated with this issue is:

```
function nix_decode_json_file($file, $error) {
  if (!file_exists($file)) {
    throw new \RuntimeException(sprintf($error, $file));
  }
  $decoded = json_decode(file_get_contents($file), true);

  if (json_last_error() !== JSON_ERROR_NONE) {
    throw new \RuntimeException(sprintf("Cannot decode %s, because: %s", $file, json_last_error_msg()));
  }

  return $decoded;
}
```

... from the NixOS Nextcloud module.

While it's strange that `file_exists` and `file_get_contents` don't seem to agree on whether the file exists, I guess that could be a race condition. The more serious problem is that the `RuntimeException` is returned as a HTTP 200 response, which then gets cached - turning an intermittent issue into a longer-running one.

I wonder if we could configure PHP to send the `Warning` to the error log instead of to the page?

### Steps to reproduce

Create a nextcloud instance with an agenix-managed secretFile, and refresh the Web UI while redeploying the secrets.

### Expected behaviour

Ideally it should not return an error response (perhaps retry reading the file a few times?), but if the error does occur it should be in a HTTP 500 response so it doesn't get incorrectly cached.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

/cc @stuebinm since you touched this logic in 095c27c9d5e6b5d4d8f7a067ee413ca0ca47c56b

### System metadata

on nixpkgs d32f2d1750d61a476a236526b725ec5a32e16342

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/386112
