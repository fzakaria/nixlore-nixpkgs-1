From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: opening links does't work for Firefox in Wayland.
Date: Mon, 29 Jul 2024 18:50:52 +0000
Message-ID: <330916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330916
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nothing happens when clicking on a link when using Firefox in a normal Wayland session. If Firefox is not running, it will not launch.

### Steps To Reproduce
1. Start a Wayland session;
2. Have Firefox as your default browser;
3. Click on any link in Vesktop. 

### Expected behavior
Firefox would open the desired webpage.

### Additional context
- Clicking on links does not output any error, not unlike #78961; however that is about the official client and the specified fix does not apply for Vesktop.
- Setting another browser works as expected (verified with `chromium`).
- I am running _Firefox_ in Xwayland (`MOZ_ENABLE_WAYLAND=0` envvar). Running it natively in Wayland makes no difference.
- Interestingly, running _Vesktop_ with `--ozone-platform=x11` resolves this issue: links open right away both on Xwayland Firefox and on Wayland Firefox; if Firefox wasn't running, it will also start up and open the desired webpage.
- The Flatpak release of Vesktop does not suffer from this issue, hence why I thought it was an issue for `nixpkgs`.
- My system is running KDE Plasma 6.1.3, links open fine in Firefox when xdg-open 'ed or when clicked on from any other application.

### Notify maintainers
@getchoo
@Scrumplex
@vgskye
@pluiedev

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.11-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330916
