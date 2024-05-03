From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.udev.extraRules doesnt work with udev rules that use uaccess
Date: Fri, 03 May 2024 02:24:49 +0000
Message-ID: <308681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308681
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It's not possible to add rules to udev that uses `TAG+="uaccess"` using `services.udev.extraRules`, because it adds to `99-local.rules`. The 99 priority is too late for `uaccess` to apply, as "documented" [here](https://github.com/systemd/systemd/issues/4288#issuecomment-348166161).

There is a workaround documented [here](https://github.com/NixOS/nixpkgs/issues/210856).

### Steps To Reproduce
Add a rule like:

```
  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="2104", ATTRS{idProduct}=="0127", TAG+="uaccess"
  '';
```

and observe you won't actually get user access to the device.

### Expected behavior

If possible, we could change extraRules to just use a lower priority that allows uaccess (thought that may have unwanted side effects since people may actually expect it to run at the very end). 

At the very least it would be ideal to have the behavior/caveat clearly documented in services.udev.extraRules option and I think we could add an additional rules option that allows you to use uaccess without having to use the workaround? It took me awhile to figure out what was wrong when working through this, and I expect long term I won't be the last one.

### Notify maintainers

@rnhmjoj you added the original option, and fixed the i2c issue, so maybe have some thoughts about the ideal approach. To fix the i2c issue in [this](https://github.com/NixOS/nixpkgs/pull/255305/files) the change was to just write a new file with a lower priority. But for a user testing a peripheral and they just want to add a rule in their config or something, it seems like being able to pass the rule to a `services.udev` option itself would be useful.


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308681
