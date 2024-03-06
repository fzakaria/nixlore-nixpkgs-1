From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem specifying settings for containerd service
Date: Wed, 06 Mar 2024 09:19:31 +0000
Message-ID: <293708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293708
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to specify a containerd configuration - I enabled the service in NixOS and provided some settings. The [documentation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containerd.nix#L37C9-L37C49) for the settings indicates that the settings should be provided as:
```
Verbatim lines to add to containerd.toml
```
However, when I specify the settings as they would appear in a toml file, I get this error:
```
error: The option `virtualisation.containerd.settings' is defined multiple times while it's expected to be unique.
```
To me, this error was quite confusing - I found that if I specified the containerd settings as an attrset rather than verbatim as they would appear in containerd.toml, it worked fine.

A couple of observations:
-  I guess the error is generated as content for containerd.toml was specified in two distinct ways (once as some string representation and once as an attrset as specified within the module itself) and an error was generated when trying to merge these two different representations. In any case, a clearer error message would be helpful
- I think the description of the settings field should be more like 'an attrset containing settings which will written to containerd.toml in toml format' - I'm not sure if they get merged with some defaults

### Steps To Reproduce

1. Add this to a `configuration.nix`:
```
  virtualisation = {
    # docker = {
    #   enable = true;
    #   extraOptions = " --containerd /run/containerd/containerd.sock";
    # };
    containerd = {
      enable = true;
      # when settings are specified as an attrset, it works...
      # settings = {
      #   version = 2;
      #   proxy_plugins = {
      #     soci = {
      #       type = "snapshot";
      #       address = "/run/soci-snapshotter-grpc/soci-snapshotter-grpc.sock";
      #     };
      #   };
      # };
      # when settings are specified as a string which would appear verbatim in config.toml, it doesn't work...
      settings = ''
      disabled_plugins = ["io.containerd.grpc.v1.cri"]
      imports = []
      oom_score = 0
      plugin_dir = ""
      required_plugins = []
      temp = ""

      [grpc]
        address = "/run/containerd/containerd.sock"
        gid = 0
        max_recv_message_size = 16777216
        max_send_message_size = 16777216
        tcp_address = ""
        tcp_tls_ca = ""
        tcp_tls_cert = ""
        tcp_tls_key = ""
        uid = 0
      ''; 
    };

```
2. run `nixos-rebuild switch`

### Expected behavior
- a clearer error message indicating what the problem is

### Screenshots
![2024-03-06_10-03](https://github.com/NixOS/nixpkgs/assets/540360/bbfcc60a-ea99-45dd-b911-0ac46ae55c7e)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@offline @vdemeester @endocrimes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
🕙 10:12:57 ❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.7, NixOS, 23.11 (Tapir), 23.11.20240304.617579a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `not found`
```
I'm using flakes with containerd picked up from:
```
    nixpkgs.url = "github:nixos/nixpkgs/nixos-23.11";
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293708
