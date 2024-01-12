From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 12 Jan 2024 02:48:13 +0000
Message-ID: <278969.rc1449733516@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1449169806@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1449169806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1449733516
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

CDI generation auto-detects mode as "nvml".

It's using different modes during container invocations though. In #280184 it's complaining like this, so I guess there it's failing in "legacy" mode?

```bash
docker run --gpus=all -it ubuntu bash

docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container
process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: Auto-detected mode as 'legacy'
nvidia-container-cli: ldcache error: open failed: /sbin/ldconfig: no such file or directory: unknown.
ERRO[0000] error waiting for container:
```

It works in this patch because of one of the changed `/sbin/ldconfig` paths. I'm not sure which one though :sweat_smile: I'm also not sure whether just brute-forcing this is the way to go. It's certainly curious that this works on nixpkgs variant of ldconfig. Seems to just look for the file but not invoke it?
