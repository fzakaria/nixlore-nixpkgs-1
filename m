From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Mon, 08 Jan 2024 18:25:52 +0000
Message-ID: <279235.rc1445114775@nixpkgs.nixlore.dev>
In-Reply-To: <279235.patch.35b1062d5899@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev> <279235.patch.35b1062d5899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1445114775
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix

This currently breaks `virtualisation.docker.enableNvidia`:

```
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: Auto-detected mode as 'legacy'
nvidia-container-cli: ldcache error: open failed: /sbin/ldconfig: No such file or directory.  ...
```

...the cause is likely in the update, rather than in the patches
