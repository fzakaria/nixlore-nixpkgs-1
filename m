From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/restic: Run prune and check in separate systemd services
Date: Thu, 29 May 2025 15:03:15 +0000
Message-ID: <412106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412106
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My systems are backed up by the regular timer triggering the service on a regular schedule. For the "normal" periodic runs it is perfect to have prune and check running as well.
Before I deploy any larger changes to my systems I manually start the backup, just to avoid losing any data between the last automatic backup and the deployment. For these manual operations it's a bit inconvenient that prune and check are running, because they take the most time when I run the backup service and I don't really need them at that point as I just want to have a quick snapshot for restoring in case anything goes wrong.
So my idea would be to split the current service and timer into two or three services/timers. One for creating the snaphots and then one for doing the pruning and checking. The dependencies between them must be configured correctly so that the previous operation has finished already.
Then it should be possible to start only the snapshot service and have it finish quickly while the pruning and checking services will just run on their regular schedule.

Does that make sense? CC @mbrgm @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412106
