From: "vladikir" <vladikir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/programs/rust-motd.nix: both "url" and "loc" in weather section does not connect to fetch weather
Date: Fri, 14 Mar 2025 16:30:53 +0000
Message-ID: <389864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389864
X-GitHub-Login: vladikir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Configuration mostly works, except for weather section.

loc="Dublin,Ireland" setting gives the following output

Weather error: https://wttr.in/Dublin,Ireland?0: Connection Failed: Connect error: Address family not supported by protocol (os error 97)

Same output when using http://wttr.in/ via "url" setting in the same session.

Setting user_agent does not change error message.
user_agent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36";

### Steps to reproduce

add the following configuration, rebuild re-login via ssh

programs.rust-motd = {
    enable = true;
    enableMotdInSSHD = true;
    order = [  "weather" "service_status" "uptime" "memory" ];
    settings = {
      uptime = {
        prefix = "Up";
      };
      memory = {
        swap_pos = "beside";
      };
      weather = {
        loc = "Dublin,Ireland";
        user_agent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36";
      };
};

### Expected behaviour

motd file generated correctly, including weather

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.714127.f5a32fa27df9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389864
