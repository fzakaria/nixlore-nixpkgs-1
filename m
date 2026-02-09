From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 09 Feb 2026 17:00:04 +0000
Message-ID: <416165.c3872863332@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3872863332
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `allowConfigWrite = true` seems to break the service -- just try adding it to the NixOS test (`nixos/tests/sabnzbd-module.nix`) and see:
```
systemd[1]: Starting sabnzbd server...
sabnzbd-pre-start[1109]: Traceback (most recent call last):
sabnzbd-pre-start[1109]:   File "/nix/store/jk124ww1dlhqqhg3nfs38q78cqz0frl0-config_merge.py", line 16, in <module>
sabnzbd-pre-start[1109]:     raise Exception(f"Instructed to merge {path} but not found or not a file")
sabnzbd-pre-start[1109]: Exception: Instructed to merge /var/lib/sabnzbd/sabnzbd.ini but not found or not a file
systemd[1]: sabnzbd.service: Control process exited, code=exited, status=1/FAILURE
systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
systemd[1]: Failed to start sabnzbd server.
```
