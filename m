From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Fri, 20 Sep 2024 12:24:08 +0000
Message-ID: <343204.c2363604446@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2363604446
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some issue when running all updated packages together and only using wireguard:
```
2024-09-20T12:22:23.944299 | asyncio:1820 | ERROR | Exception in callback AgentListener._on_background_task_stopped(<Task finishe...net failed.')>)
handle: <Handle AgentListener._on_background_task_stopped(<Task finishe...net failed.')>)>
Traceback (most recent call last):
  File "/nix/store/wlnlykpg9pwb0zxiv2m12slm65p21sra-python3.12-proton-vpn-network-manager-0.6.3/lib/python3.12/site-packages/proton/vpn/backend/linux/networkmanager/protocol/wireguard/local_agent/fallback_local_agent.py", line 129, in connect
    return await loop.run_in_executor(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
TimeoutError: timed out

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/asyncio/events.py", line 88, in _run
    self._context.run(self._callback, *self._args)
  File "/nix/store/wlnlykpg9pwb0zxiv2m12slm65p21sra-python3.12-proton-vpn-network-manager-0.6.3/lib/python3.12/site-packages/proton/vpn/backend/linux/networkmanager/protocol/wireguard/local_agent/listener.py", line 130, in _on_background_task_stopped
    background_task.result()
  File "/nix/store/wlnlykpg9pwb0zxiv2m12slm65p21sra-python3.12-proton-vpn-network-manager-0.6.3/lib/python3.12/site-packages/proton/vpn/backend/linux/networkmanager/protocol/wireguard/local_agent/listener.py", line 72, in _run_in_background
    self._connection = await self._connector.connect(domain, credentials)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wlnlykpg9pwb0zxiv2m12slm65p21sra-python3.12-proton-vpn-network-manager-0.6.3/lib/python3.12/site-packages/proton/vpn/backend/linux/networkmanager/protocol/wireguard/local_agent/fallback_local_agent.py", line 133, in connect
    raise LocalAgentError(
proton.vpn.backend.linux.networkmanager.protocol.wireguard.local_agent.fallback_local_agent.LocalAgentError: Local agent connection to node-de-19.protonvpn.net failed.
```
A new (partial) rust-module with python-bindings got released here - so I guess we need this one for the update as well: https://github.com/ProtonVPN/python-proton-vpn-local-agent
