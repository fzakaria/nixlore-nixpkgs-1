From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clash Verge: Clash verge doesn't display correctly.
Date: Tue, 07 May 2024 13:39:09 +0000
Message-ID: <309839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309839
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating to the newest nvidia driver and use run display manager on nvidia graphics card. Clash verge doesn't display correctlly. It was reported in the upstream. However, it is seemed that it won't be fixed.

 [https://github.com/clash-verge-rev/clash-verge-rev/issues/818](https://github.com/clash-verge-rev/clash-verge-rev/issues/818)

In this issue, it is said that `WEBKIT_DISABLE_COMPOSITING_MODE=1 clash-verge` works.

By the way, 1.6.0 add an service to run TUN mode. Should we add it?

Let's add it like this:
```nix
systemd.services.clash-verge-rev = {
    enable = true;
    description = "Clash Verge Rev Service";
    serviceConfig = {
      ExecStart = "${pkgs.clash-verge-rev}/lib/clash-verge/resources/clash-verge-service";
    };
    wantedBy = [ "multi-user.target" ];
  };
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch to nvidia card
2. Install the newest driver
3. Open the app

### Expected behavior
Display correctlly.
d any other context about the problem here.

### Notify maintainers

@Guanran928 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25-rt29, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/wxt/.nix-defexpr/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309839
