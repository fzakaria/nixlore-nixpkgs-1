From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernels after 6_9 have a performance regression in AMD gpu in some apps
Date: Fri, 23 Aug 2024 07:17:45 +0000
Message-ID: <336713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336713
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Linux 6.10 introduced some changes in the amdgpu code that cause framedrops in XWayland (gimp, all games in proton, wine ...)

The issue is tracked upstream here
https://gitlab.freedesktop.org/drm/amd/-/issues/3528#note_2512401

I see these options:
- Bring back linux_6_9 until the issue is fixed upstream. 
  Pros: easier to do, Cons: It's not getting any upstream update.
- Apply the patches mentioned in the freedesktop link to linux_6_10 and linux_6_11.
  Pros: Does not require having an unmaintained kernel in nixpkgs, Cons: I don't know if the patch has any secondary effects.
- Apply the patches mentioned in the freedesktop link to linux_6_10 and linux_6_11  but expose them with a different package name.
  Pros: Does not require having an unmaintained kernel in nixpkgs, only user interested in fixing the framedrops have to use a patched kernel, Cons: I think it will imply adding a bunch of new kernels because of all the variants (zen, xanmod...).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336713
