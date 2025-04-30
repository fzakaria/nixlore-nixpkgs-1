From: "CoderBose" <CoderBose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-java-format: Line breaks being added after multi-line strings
Date: Wed, 30 Apr 2025 16:45:55 +0000
Message-ID: <403104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403104
X-GitHub-Login: CoderBose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Recently, google-java-format began inserting trailing backslashes (\) after multiline string literals, altering their formatting. This change introduces unnecessary visual noise and, in some contexts, can interfere with expectations around string layout in source-controlled files.

### Steps to reproduce

1. Create a small java file like below:
```
import org.springframework.http.MediaType;

public class Example {
  public void method(WebTestClient webTestClient) {
    webTestClient
        .post()
        .uri("/internal/v1/foo")
        .accept(MediaType.APPLICATION_JSON)
        .contentType(MediaType.APPLICATION_JSON)
        .bodyValue("""
            {
              "given":{"void":456}
            }""")
        .exchange()
        .expectStatus()
        .isOk()
        .expectBody()
        .json("{'result': [{'void': {}}]}", true);
  }
}
```
2. Format the file with google-java-format version: 1.19.0, and observe the output:
```
<         .bodyValue("""
---
>         .bodyValue(
>             """
```
3. Now, format the file with google-java-format version 1.26.0, the output now looks like:
```
<             }""")
---
>             }\
>             """)
```
Observe the additional new line character.

### Expected behaviour

The formatter needn't add a new line character.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

priyanka.bose@MV57NXJYR google-java-formatter-bug % nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/payknwvdlscbygd2zm2ci1dqvdcva7wz-DarwinTools-1
  /nix/store/39k3jf9ynmwyfx89mk1bg4x77a390w2w-nix-info
copying path '/nix/store/payknwvdlscbygd2zm2ci1dqvdcva7wz-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/39k3jf9ynmwyfx89mk1bg4x77a390w2w-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hk6qzjbqrvm6wmdj37pl7k5ip9iypbay-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403104
