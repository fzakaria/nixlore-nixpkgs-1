From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: workDir doesn't work
Date: Sat, 17 Feb 2024 01:48:17 +0000
Message-ID: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm not sure if I'm using it wrong, but it doesn't really seem like `workDir` is ... working.

I have to pre-create the directories, and then when the service runs, it doesn't have permissions:

```
----------------------------------------------
Feb 13 11:18:37 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: # Authentication
Feb 13 11:18:40 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: √ Connected to GitHub
Feb 13 11:18:40 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: # Runner Registration
Feb 13 11:18:40 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: A runner exists with the same name
Feb 13 11:18:40 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: √ Successfully replaced the runner
Feb 13 11:18:42 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: √ Runner connection is good
Feb 13 11:18:42 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: # Runner settings
Feb 13 11:18:42 raisin k60s1knv2a6qgraaas8vrqdp4dhvlwpi-github-runner-raisin-default-configure.sh[897175]: √ Settings Saved.
Feb 13 11:18:42 raisin w35vw1gpw7bafgfzhcf6wacp8vx89ypb-github-runner-raisin-default-setup-work-dirs.sh[897209]: ln: failed to create symbolic link '/var/lib/github-runners/raisin-default/_diag': Permission denied
Feb 13 11:18:42 raisin systemd[1]: github-runner-raisin-default.service: Control process exited, code=exited, status=1/FAILURE
Feb 13 11:18:42 raisin systemd[1]: github-runner-raisin-default.service: Failed with result 'exit-code'.
Feb 13 11:18:42 raisin systemd[1]: Failed to start GitHub Actions runner.
Feb 13 11:18:42 raisin systemd[1]: github-runner-raisin-default.service: Consumed 1.482s CPU time, received 333.9K IP traffic, sent 34.8K IP traffic.
```

This is on nixos-unstable after the recent github-runner cleanup PR was merged. I was using my custom hacked thing, so I don't know if this is a regression or not.

I'm also not sure how to manually fix this given the usage of DynamicUser. Maybe some StartExecPre or tmpfiles.d magic that is missing that should be ensuring the dir is there?

see: https://github.com/NixOS/nixpkgs/pull/284814

cc: @veehaitch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289422
