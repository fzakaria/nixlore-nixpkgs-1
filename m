From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server: add util-linux to PATH and replace python3.pkgs by python3Packages
Date: Thu, 11 Apr 2024 22:10:40 +0000
Message-ID: <303472.c2050642297@nixpkgs.nixlore.dev>
In-Reply-To: <303472@nixpkgs.nixlore.dev>
References: <303472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303472#issuecomment-2050642297
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test OK locally, this fixes the "Could not start auxiliary console process" error when starting a container from GNS3 Server.

Stack trace was:
```console
During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/v5l1x2zawwdndnav9vydmzz3zyfyx9d5-gns3-server-2.2.46/lib/python3.11/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/nix/store/v5l1x2zawwdndnav9vydmzz3zyfyx9d5-gns3-server-2.2.46/lib/python3.11/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 330, in update
    await container.update()
  File "/nix/store/v5l1x2zawwdndnav9vydmzz3zyfyx9d5-gns3-server-2.2.46/lib/python3.11/site-packages/gns3server/compute/docker/docker_vm.py", line 459, in update
    await self.start()
  File "/nix/store/v5l1x2zawwdndnav9vydmzz3zyfyx9d5-gns3-server-2.2.46/lib/python3.11/site-packages/gns3server/compute/docker/docker_vm.py", line 512, in start
    await self._start_aux()
  File "/nix/store/v5l1x2zawwdndnav9vydmzz3zyfyx9d5-gns3-server-2.2.46/lib/python3.11/site-packages/gns3server/compute/docker/docker_vm.py", line 539, in _start_aux
    raise DockerError("Could not start auxiliary console process: {}".format(e))
gns3server.compute.docker.docker_error.DockerError: Could not start auxiliary console process: [Errno 2] No such file or directory: 'script'
```
