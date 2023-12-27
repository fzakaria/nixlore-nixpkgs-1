From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default port value in Nebula service causes issues on local networks / lighthouse inside same NAT
Date: Wed, 27 Dec 2023 09:22:05 +0000
Message-ID: <277066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277066
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a "lighthouse" and a regular "roaming" node are on the same network and the default value for `listen.port` (`4242`) is used, nodes occasionally enter a consistent failure state while trying to connect. I suspect this occurs when Nebula tries to NAT-punch with the local router and always tries to connect to the lighthouse instead of the roaming node.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a lighthouse node and roaming node
2. Port-forward port 4242 for the lighthouse node
3. Forget to set a value for `port` in the Nebula config
4. Observe intermittent failures

### Expected behavior
The value of `port` should be required, with a link to Nebula docs: https://nebula.defined.net/docs/config/listen/#listenport

### Additional context
I'm not entirely sure, but logs from the issue indicate the lighthouse-node handshakes are both sending packets to "192.168.1.1:4242", which is port-forwarded to the lighthouse (I'm in a dual-NAT setup unfortunately; this is the IP of the outer NAT). Explicitly setting the port to `0` (to automatically select an ephemeral port) on the roaming nodes immediately fixes the issue.

### Notify maintainers
@Jaculabilis (wrote the initial module with the port default)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277066
