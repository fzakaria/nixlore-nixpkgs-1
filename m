From: "audishos" <audishos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphics glitches in electron apps
Date: Mon, 05 Aug 2024 15:29:01 +0000
Message-ID: <332512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332512
X-GitHub-Login: audishos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Graphical glitches appearing in updated versions of electron based apps making them unusable.

### Steps To Reproduce
This issue is present when a new version of an electron app is installed on my system. All of the latest versions of Discord and its forks (I primarily use Vesktop) as well as Spotify began exhibiting this behaviour when they were updated to the latest available version.

### Expected behavior

### Screenshots
![2024-08-05T11:12:56,876806387-04:00](https://github.com/user-attachments/assets/e6c4758c-74b9-44c8-ba0f-2e445c2fa156)

### Additional context
I was able to get Vesktop working again by explicitly installing an older version via the following configuration in combination with the `--impure` flag:
```
let
  oldPkgs = import
    (builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/336eda0d07dc5e2be1f923990ad9fdb6bc8e28e3.tar.gz";
      sha256 = "sha256:0v8vnmgw7cifsp5irib1wkc0bpxzqcarlv8mdybk6dck5m7p10lr";
    })
    { };
in
{
  home.packages = with oldPkgs; [
    vesktop
  ];
}
```
My DE is Wayland/Sway

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240802.d049530`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos-23.05"`
 - channels(audisho): `"nixos"`
 - nixpkgs: `/nix/store/920a6ivyd50598z8djw9x3mr33gys0j5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332512
