From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Sat, 10 Feb 2024 04:10:05 +0000
Message-ID: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I think this may be related: https://github.com/sddm/sddm/issues/1391

### Steps To Reproduce

I honestly have no idea how to re-produce this?

Maybe
```nix
  services = {
    xserver = {
      enable = true;
      desktopManager.plasma5 = {
        enable = true;
      };
      displayManager.sddm = {
        enable = true;
        wayland.enable = false;
      };
    };
  };
}

```
When my computer boots I'm dropped into SDDM, once I log in the SDDM freezes though I can switch TTYs.

### Additional context
```
Feb 09 23:03:59 e39 sddm[1471]: Session started true
Feb 09 23:03:59 e39 sddm-helper[1856]: [PAM] Closing session
Feb 09 23:03:59 e39 sddm-helper[1856]: pam_unix(sddm:session): session closed for user anthony
Feb 09 23:03:59 e39 sddm-helper[1856]: pam_kwallet5(sddm:session): pam_kwallet5: pam_sm_close_session
Feb 09 23:03:59 e39 sddm-helper[1856]: pam_kwallet5(sddm:setcred): pam_kwallet5: pam_sm_setcred
Feb 09 23:03:59 e39 sddm-helper[1856]: [PAM] Ended.
Feb 09 23:03:59 e39 sddm[1471]: Auth: sddm-helper exited with 1
```
```
cat ~/.local/share/sddm/wayland-session.log
/tmp/xsess-env-plmGqS: line 47: UID: readonly variable
```
### Notify maintainers

@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.20240207.6832d0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l6ymqz1y4fiy57xh6f3y23zwp0i9lr4f-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287646
