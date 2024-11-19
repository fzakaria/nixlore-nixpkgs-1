From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Tue, 19 Nov 2024 03:51:57 +0000
Message-ID: <353610.c2484651748@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2484651748
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg test failure
```bash
container init: error mounting "/run/current-system/sw/bin" to rootfs at "/bin": mount dst=/bin, dstFd=/proc/thread-self/fd/8, flags=0x5020: operation not permitted
rootless # [   65.775141] conmon[1000]: conmon c538799f57dae22099d8 <error>: Failed to create container: exit status 1
rootless # Error: runc: runc create failed: unable to start container process: error during container init: error mounting "/run/current-system/sw/bin" to rootfs at "/bin": mount dst=/bin, dstFd=/proc/thread-self/fd/8, flags=0x5020: operation not permitted: OCI permission denied
rootless # [   65.852220] su[970]: pam_unix(su:session): session closed for user alice
rootless: output: 
Test "Run container rootless with runc" failed with error: "command `su alice -l -c 'podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10'` failed (exit code 126)"
```
But, seems to build fine locally. Not sure if it's just an ofborg issue.
