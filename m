From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Fri, 17 May 2024 19:28:08 +0000
Message-ID: <312253.c2118246848@nixpkgs.nixlore.dev>
In-Reply-To: <312253@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#issuecomment-2118246848
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out https://github.com/nix-community/NixOS-WSL/issues/433. I wasn't aware that NixOS WSL had this `wsl.useWindowsDriver` which solves the issue.

Linking the Window driver files (as done by this option) is probably a better approach than what I proposed here. I don't think this PR is needed anymore.

For reference, I couldn't make it work (without the above mentioned option) using the `--driver-root` and `--library-search-path` flags from `nvidia-ctk cdi generate`:
```shell
nvidia-ctk --debug cdi generate \
  --discovery-mode wsl \
  --driver-root /usr/lib/wsl/lib/ \
  --library-search-path /usr/lib/wsl/lib/
```
Output
```
DEBU[0000] Locating NVIDIA Container Toolkit CLI as nvidia-ctk
DEBU[0000] Locating "nvidia-ctk" in ...
DEBU[0000] Checking candidate '/run/current-system/sw/bin/nvidia-ctk'
DEBU[0000] Found 1 candidates; ignoring further candidates
DEBU[0000] Found nvidia-ctk candidates: [/run/current-system/sw/bin/nvidia-ctk]
DEBU[0000] Using NVIDIA Container Toolkit CLI path nvidia-ctk
DEBU[0000] Locating /dev/dxg
DEBU[0000] Locating "/dev/dxg" in [/usr/lib/wsl/lib /usr/lib/wsl/lib/dev]
WARN[0000] Could not locate /dev/dxg: pattern /dev/dxg not found
ERRO[0000] failed to generate CDI spec: failed to create edits common for entities: failed to create discoverer for WSL driver: failed to initialize dxcore: failed to initialize dxcore context
```
