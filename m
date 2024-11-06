From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: silverbullet crashes after restarting the service
Date: Wed, 06 Nov 2024 12:37:24 +0000
Message-ID: <354003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354003
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After restarting the silverbullet service, it crashes. The first start works when there is no data in `/var/lib/silverbullet`, but as soon as that gets generated, trying to start silverbullet again fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go into your fork of nixpkgs and apply this patch to the existing nixos test:
```diff
diff --git a/nixos/tests/silverbullet.nix b/nixos/tests/silverbullet.nix
index e7e3cf536558..995eec7128e9 100644
--- a/nixos/tests/silverbullet.nix
+++ b/nixos/tests/silverbullet.nix
@@ -43,5 +43,9 @@ import ./make-test-python.nix ({ lib, ... }: {
     assert int(configured.succeed(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer test'")) == 200
     assert int(configured.fail(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer wrong'")) == 401
     configured.succeed(f"test -d '{SPACEDIR}'")
+
+    configured.succeed("systemctl restart silverbullet.service")
+    configured.execute("sleep 15") # wait_for_unit doesn't seem to work here
+    assert int(configured.succeed(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer test'")) == 200
   '';
 })
```
2. Run `nix build .#nixosTests.silverbullet`
3. Observe the failure

### Logs

silverbullet.service log after restart (trimmed)
```
Using KV as a database backend (/home/test/silverbullet/.silverbullet.db).
Going to start SilverBullet binding to localhost:3001
Using local disk as a storage backend: /home/test/silverbullet
Unhandled rejection: PromiseRejectionEvent {
  bubbles: false,
  cancelable: true,
  composed: false,
  currentTarget: Window {},
  defaultPrevented: false,
  eventPhase: 2,
  srcElement: null,
  target: Window {},
  returnValue: true,
  timeStamp: 0,
  type: "unhandledrejection",
  promise: Promise {
    <rejected> ReferenceError: window is not defined
    at IV.hashSHA256 (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:87:33860)
    at IV.init (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:87:33272)
    at eventLoopTick (ext:core/01_core.js:175:7)
    at async zX.init (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2384:18073)
    at async rX.start (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2385:7437)
    at async F.gj [as actionHandler] (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2385:13469244)
    at async F.execute (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:24:8601)
    at async F.parseCommand (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:24:6314)
    at async file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2418:6541
  },
  reason: ReferenceError: window is not defined
    at IV.hashSHA256 (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:87:33860)
    at IV.init (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:87:33272)
    at eventLoopTick (ext:core/01_core.js:175:7)
    at async zX.init (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2384:18073)
    at async rX.start (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2385:7437)
    at async F.gj [as actionHandler] (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2385:13469244)
    at async F.execute (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:24:8601)
    at async F.parseCommand (file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:24:6314)
    at async file:///nix/store/w55cjcm10y9qidjxcjd5kq6x1mj9bh76-silverbullet-0.9.4/lib/silverbullet.js:2418:6541
}
```
### Expected behavior
Test should pass.

### Additional context
I noticed this issue when trying to set up silverbullet on our raspberry pi 4. Another thing is this issue doesn't happen without setting `SB_USER` and `SB_AUTH_TOKEN` environment variables.

### Notify maintainers

cc @aorith

### Metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241025.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user
/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/f109fmh4i01j5h5l5b5qd2lmas1v8y8j-lix-2.91.1/share`
 - nixpkgs: `/nix/store/chnzzrb2jz9998kwxlwy43sm9rayd9l0-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354003
