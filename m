From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No icons in KDE Dolphin
Date: Thu, 17 Oct 2024 18:48:20 +0000
Message-ID: <349342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349342
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching Dolphin using a shortcut there are no icons. This could be via the kde short cuts menu, i3 or otherwise.
When dolphin is launched via krunner or otherwise graphically native tool it is fine.



### Steps To Reproduce
Steps to reproduce the behavior:
1. set a shortcut for dolphin in KDE, or use the default "meta+E" shortcut
2. dolphin launches
3. see there are no icons
4. cry

### Expected behavior
A clear and concise description of what you expected to happen.
1. set a shortcut for dolphin in KDE, or use the default "meta+E" shortcut
2. dolphin launches
3. see there icons where there are supposed to be
4. go on with my day

### Screenshots
If applicable, add screenshots to help explain your problem.

![image](https://github.com/user-attachments/assets/b0de4abc-86d8-4f4b-a5a6-5231ed272957)
![image](https://github.com/user-attachments/assets/66145ebe-11b3-405b-b80b-c53eed357b63)

### Additional context
Add any other context about the problem here.

This doesn't happen with the stable branch (24.04) as the version is lower. I've tested this with the stable repo and everything works as expected. This has only just recently become an issue. I suspect it's because of the new change put into unstable.

### Notify maintainers

@r-ryantm 

### Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20241014.a3c0b3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

I found a fix.

I was using:

```
displayManager = {
  session = [
    {
      manage = "desktop";
      name   = "plasma6+i3";
      start  = "exec env KDEWM=${pkgs.i3}/bin/i3 ${pkgs.plasma-workspace}/bin/startplasma-x11";
    }
  ];
};
```

Now I'm just using the standard `plasmax11` session with: `xserver.displayManager.defaultSession = "plasmax11"`

And I set home-manager with:

```
systemd.user = {
  enable = true;

  services = {
    plasma-i3 = {
      Unit = {
        Description = "Launch Plasma with i3";
        Before      = "plasma-workspace.target";
      };

      Service = {
        ExecStart = "/run/current-system/sw/bin/i3";
        Restart   = "on-failure";
      };
    };

    plasma-kwin_x11 = { };
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349342
