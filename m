From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Tue, 10 Jun 2025 20:14:41 +0000
Message-ID: <371556.c2960472854@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-2960472854
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up the inputs and formatting a little, using the nordvpn PR as a reference. 

- https://github.com/NixOS/nixpkgs/compare/master...ruffsl:pkg-wifiman-2
- bf4ee6a6c5c110cd870a1befa95b2ab3f59d6d76

Perhaps @SanferDsouza might have some suggestions on packaging this VPN app as well.

- https://github.com/NixOS/nixpkgs/pull/406725

---

> Have you tried the teleport?

Just tried it and it didn't seem to work. But then again, neither was the teleport app on android with my phone until I rebooted the target unifi router. So things could just be unstable on my end. Could you give it a test?

Here is the relevant and redacted stdout from the daemon: 

```
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ nix develop .
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ sudo wifiman-desktopd
...
2025-06-10T14:44:28-05:00 INFO: no active connection
2025-06-10T14:44:32-05:00 INFO: Tauri: Toggling teleport on: true
2025-06-10T14:44:32-05:00 INFO: Tauri: Connecting teleport
2025-06-10T14:44:32-05:00 INFO: Checking encryption
2025-06-10T14:44:32-05:00 INFO: Checking encryption, OK.
2025-06-10T14:44:32-05:00 INFO: activate connection: ...
2025-06-10T14:44:32-05:00 INFO: Teleport.On with timeout 1m0s
2025-06-10T14:44:32-05:00 INFO: getting ICE configuration ...
2025-06-10T14:44:32-05:00 INFO: Checking encryption
2025-06-10T14:44:32-05:00 INFO: Checking encryption, OK.
2025-06-10T14:44:32-05:00 INFO: IoT host: ....iot.us-west-2.amazonaws.com
2025-06-10T14:44:33-05:00 INFO: Subscribed to topic: client/us-west-2:...
2025-06-10T14:44:33-05:00 INFO: MQTT message:
2025-06-10T14:44:33-05:00 INFO: ...
...

2025-06-10T14:44:33-05:00 INFO: Published to topic client/us-west-2:...
2025-06-10T14:44:33-05:00 INFO: Received message: ...
...
 from topic: client/us-west-2:...

2025-06-10T14:44:33-05:00 INFO: getting ICE key 
2025-06-10T14:44:33-05:00 INFO: waitForResponse
2025-06-10T14:44:33-05:00 ERROR: [400 Bad Request] failed during [ice config]: unexpected HTTP code
2025-06-10T14:44:33-05:00 ERROR: Tauri: Error while connecting teleport: Cant activate teleport
2025-06-10T14:44:33-05:00 INFO: Tauri: Analytics event sent: Teleport | Connect
2025-06-10T14:44:33-05:00 INFO: Tauri: Teleport state on: false
```

One issue is that user login session for a unif account doesn't seem to persist across desktop or daemon restarts. I suspect this may be a matter of the daemon not yet being patched to write to a persistent etc path or something. From other traceback error messages prior, this app seems to include Rust code, so I wonder of ICE is referencing the GUI library:

- https://iced.rs/ 

---

cc @turtton @dfrankland , from prior github searches, I suspect you may be interested in this nix PR as well.
- https://github.com/search?q=wifiman-desktop+language%3ANix&type=code

## Related:

On the topic of repackaging wifiman for non-debian distros:

- https://github.com/abn/wifiman-desktop-rpm
