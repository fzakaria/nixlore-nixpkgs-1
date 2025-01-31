From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: include binaries from driver package
Date: Fri, 31 Jan 2025 21:22:15 +0000
Message-ID: <372320.c2628420825@nixpkgs.nixlore.dev>
In-Reply-To: <372320@nixpkgs.nixlore.dev>
References: <372320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372320#issuecomment-2628420825
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was troubleshooting the LXC hook which calls libnvidia-container, and stumbled across this PR. This change alone doesn't appear to be sufficient to meet libnvidia-container's needs, as programs such as `nvidia-smi` are not linked into `/run/opengl-drivers`. Is this a misconfiguration on my end, or do we need to change something to fix this? Only the main `nvidia.out` package appears to be linked, and not `nvidia.bin`

```
✗ ls /run/opengl-driver/bin/
nvidia-sleep.sh
```
