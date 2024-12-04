From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine module - tray icon not loading and apps.json created as read-only.
Date: Wed, 04 Dec 2024 15:28:20 +0000
Message-ID: <361790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361790
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Using NixOS 24.11 and GNOME as the DE. When enabling the Sunshine module with `capSysAdmin = true;` the tray icon does not load. The service does start though. Just the tray icon is not present. The tray icon does load if you omit `capSysAdmin = true;` but this causes the application to fail on Wayland.

Another oddity is that the `apps.json` file gets created in `.config/sunshine` as read-only, so no apps can be added to Sunshine by default. Manually marking the file as read-write works. This issue is irrespective of `capSysAdmin = true;` being set or not.

## Steps To Reproduce

Enable Sunshine in the NixOS config as below and perform a `nixos-rebuild switch`. The `apps.json` file is created as read-only and the tray icon is not present, despite the service running.

```
services.sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;
};
```
## Expected behavior

The tray icon is present while the service is running, and the `apps.json` file is created with read-write permissions so it can be edited through the GUI.

## Notify maintainers

@devusb 

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361790
