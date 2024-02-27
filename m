From: "pallix" <pallix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Tue, 27 Feb 2024 15:59:04 +0000
Message-ID: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The setting `networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns` does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a NetworkManager wifi configuration in a config file such as:
```
  networking.networkmanager.ensureProfiles.profiles = {
    my-cool-wifi = {
      connection = {
        id = "some-wifi-id";
        type = "wifi";
        interface = "$NETWORK_IFACE";
        permissions = "";
      };
      ipv4 = {
        method = "auto";
        ignore-auto-dns = "true";
        dns = "$DNS";
        dns-search = "";
      };

      wifi = {
        mode = "infrastructure";
        ssid = "$SSID";
      };

      wifi-security = {
        auth-alg = "open";
        key-mgmt = "wpa-psk";
        psk = "$PASSWORD";
      };
    };
  };
```2. Apply the configuration
3. Check the configuration is applied at `/run/NetworkManager/system-connections/my-cool-wifi.connection`
4. Restart networkmanager with "ssystemctl restart NetworkManager"
5. Wait a few seconds and `cat /etc/resolv.conf`
6. An entry is created that starts with "domain x.y.z" where `x.y.z` is pushed from the dns server.

### Expected behavior

According to https://people.freedesktop.org/~lkundrak/nm-docs/nm-settings.html, setting `ignore-auto-dns` to "true" should ignore automatically configured nameservers and search domains

There should be no line in `/etc/resolv.conf` configuring a domain ; that is there should be no line starting with "domain x.y.z".

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gzf4zwcakda1nykn6h0avh45xhjhvsz4-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291868
