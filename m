From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 20 Feb 2024 19:34:09 +0000
Message-ID: <289701.c1954922764@nixpkgs.nixlore.dev>
In-Reply-To: <289701@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1954922764
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this PR:
```
ckie@cookiemonster ~/git/nixpkgs -> nom build .#logiops
Finished at 21:27:03 after 0s
ckie@cookiemonster ~/git/nixpkgs -> sudo ./result/bin/logid -v
[DEBUG] Unsupported device /dev/hidraw0 ignored
[DEBUG] Unsupported device /dev/hidraw4 ignored
[DEBUG] Unsupported device /dev/hidraw1 ignored
[DEBUG] Ignoring virtual node on /dev/hidraw7
[INFO] Detected receiver at /dev/hidraw6
[DEBUG] Unsupported device /dev/hidraw2 ignored
[DEBUG] Unsupported device /dev/hidraw3 ignored
[DEBUG] Unsupported device /dev/hidraw12 ignored
ckie@cookiemonster ~/git/nixpkgs ->
```

Current nixpkgs head:
```
ckie@cookiemonster ~/git/nixpkgs -> sudo /nix/store/c6k15bwpf6xwf68qp2s4c8ik49haxjrp-logiops-0.2.3/bin/logid -v
[DEBUG] Unsupported device /dev/hidraw0 ignored
[DEBUG] Unsupported device /dev/hidraw1 ignored
[DEBUG] Unsupported device /dev/hidraw4 ignored
[INFO] Detected receiver at /dev/hidraw6
[DEBUG] Unsupported device /dev/hidraw2 ignored
[DEBUG] Unsupported device /dev/hidraw3 ignored
[DEBUG] Unsupported device /dev/hidraw12 ignored
[INFO] Device found: Wireless Mouse MX Master 3 on /dev/hidraw6:1
[DEBUG] /dev/hidraw6:1 remappable buttons:
[DEBUG] CID  | reprog? | fn key? | mouse key? | gesture support?
[DEBUG] 0x50 |         |         | YES        |
[DEBUG] 0x51 |         |         | YES        |
[DEBUG] 0x52 | YES     |         | YES        | YES
[DEBUG] 0x53 | YES     |         | YES        | YES
[DEBUG] 0x56 | YES     |         | YES        | YES
[DEBUG] 0xc3 | YES     |         | YES        | YES
[DEBUG] 0xc4 | YES     |         | YES        | YES
[DEBUG] 0xd7 | YES     |         |            | YES
[DEBUG] Thumb wheel detected (0x2150), capabilities:
[DEBUG] timestamp | touch | proximity | single tap
[DEBUG] YES       | YES   | YES       | YES
[DEBUG] Thumb wheel resolution: native (18), diverted (120)
[WARN] Error adding device /dev/hidraw7: std::exception
```

Adding the derivation to $XDG_DATA_DIRS and $PATH does nothing. I'm confused. I haven't tried reproducing the `systemPackages` fixing it though.
