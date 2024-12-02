From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Mon, 02 Dec 2024 18:55:04 +0000
Message-ID: <353610.c2512446678@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2512446678
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The podman test fails for me when run locally. Works fine for `HEAD^`

Last few lines:
```
vm-test-run-podman> rootless # [   59.919076] systemd[907]: Started libcontainer container 7ae5e6f90526c70805a60348cfb75f08ff2f664c25b4fa8ef04063c8b2aeab2a.
vm-test-run-podman> rootless # [   59.942466] conmon[991]: conmon 7ae5e6f90526c70805a6 <nwarn>: runtime stderr: runc create failed: unable to start container process: error during container init: error mounting "/run/current-system/sw/bin" to rootfs at "/bin": mount dst=/bin, dstFd=/proc/thread-self/fd/8, flags=0x5020: operation not permitted
vm-test-run-podman> rootless # [   59.951712] conmon[991]: conmon 7ae5e6f90526c70805a6 <error>: Failed to create container: exit status 1
vm-test-run-podman> rootless # Error: runc: runc create failed: unable to start container process: error during container init: error mounting "/run/current-system/sw/bin" to rootfs at "/bin": mount dst=/bin, dstFd=/proc/thread-self/fd/8, flags=0x5020: operation not permitted: OCI permission denied
vm-test-run-podman> rootless # [   60.078159] su[961]: pam_unix(su:session): session closed for user alice
```
