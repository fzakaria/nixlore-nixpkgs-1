From: "sstoltze" <sstoltze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waagent: fix build
Date: Mon, 11 Nov 2024 09:21:29 +0000
Message-ID: <354183.c2467634645@nixpkgs.nixlore.dev>
In-Reply-To: <354183@nixpkgs.nixlore.dev>
References: <354183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354183#issuecomment-2467634645
X-GitHub-Login: sstoltze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have discovered that this PR fixes the build, but the waagent service does not start up with python 3.12

```shell
Nov 11 09:16:35 localhost systemd[1]: Started Windows Azure Agent Service.
Nov 11 09:16:35 localhost waagent[14455]: Traceback (most recent call last):
Nov 11 09:16:35 localhost waagent[14455]:   File "/nix/store/najm5yzvdysjvrc22m8rjzf8gvhqlbxi-waagent-2.11.1.12/lib/python3.12/site>
Nov 11 09:16:35 localhost waagent[14455]:     import azurelinuxagent.agent as agent
Nov 11 09:16:35 localhost waagent[14455]:   File "/nix/store/najm5yzvdysjvrc22m8rjzf8gvhqlbxi-waagent-2.11.1.12/lib/python3.12/site>
Nov 11 09:16:35 localhost waagent[14455]:     from azurelinuxagent.ga import logcollector, cgroupconfigurator
Nov 11 09:16:35 localhost waagent[14455]:   File "/nix/store/najm5yzvdysjvrc22m8rjzf8gvhqlbxi-waagent-2.11.1.12/lib/python3.12/site>
Nov 11 09:16:35 localhost waagent[14455]:     from azurelinuxagent.common.event import initialize_event_logger_vminfo_common_parame>
Nov 11 09:16:35 localhost waagent[14455]:   File "/nix/store/najm5yzvdysjvrc22m8rjzf8gvhqlbxi-waagent-2.11.1.12/lib/python3.12/site>
Nov 11 09:16:35 localhost waagent[14455]:     from azurelinuxagent.common.osutil import get_osutil
Nov 11 09:16:35 localhost waagent[14455]:   File "/nix/store/najm5yzvdysjvrc22m8rjzf8gvhqlbxi-waagent-2.11.1.12/lib/python3.12/site>
Nov 11 09:16:35 localhost waagent[14455]:     from azurelinuxagent.common.osutil.factory import get_osutil
Nov 11 09:16:35 localhost waagent[14455]:   File "/nix/store/najm5yzvdysjvrc22m8rjzf8gvhqlbxi-waagent-2.11.1.12/lib/python3.12/site>
Nov 11 09:16:35 localhost waagent[14455]:     from distutils.version import LooseVersion as Version  # pylint: disable=no-name-in-m>
Nov 11 09:16:35 localhost waagent[14455]:     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Nov 11 09:16:35 localhost waagent[14455]: ModuleNotFoundError: No module named 'distutils'
Nov 11 09:16:35 localhost systemd[1]: waagent.service: Main process exited, code=exited, status=1/FAILURE
Nov 11 09:16:35 localhost systemd[1]: waagent.service: Failed with result 'exit-code'.
```
