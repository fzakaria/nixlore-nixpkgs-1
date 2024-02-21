From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus: does not include openvswitch in path
Date: Wed, 21 Feb 2024 12:52:23 +0000
Message-ID: <290427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290427
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using incus with openvswitch, incus needs to have openvswitch in its path for features involving openvswitch to work. As a result, when attaching an openvswitch as a bridged interface in incus, we encounter issues such as veth interface remaining active when it should be cleaned up, not being able to use openvswitch to make bridges, etc. It is not so urgent because it's easy enough to add it to the path, but it caused me some trouble until I figured out the cause.

### Steps To Reproduce
Enable openvswitch, enable incus, run "incus network create BRIDGENAME —type bridge bridge.driver=openvswitch" and notice that incus does not detect openvswitch.

### Expected behavior
If openvswitch is enabled, openvswitch will be added to incus's path, and the above command will not fail.

### Additional context
Can be resolved by adding
systemd.services.incus.path = [ pkgs.openvswitch ];

Maybe just need to check if openvswitch enabled, and if so, add it to the path by default?

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290427
