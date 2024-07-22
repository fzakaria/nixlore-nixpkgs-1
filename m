From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Mon, 22 Jul 2024 00:12:18 +0000
Message-ID: <328713.c2241829874@nixpkgs.nixlore.dev>
In-Reply-To: <328713@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#issuecomment-2241829874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
level=WARN source=gpu.go:212 msg="error looking up system memory" error="open /proc/meminfo: no such file or directory"
```

Fixed by setting `ProcSubset = "all"`.

```
level=WARN source=amd_linux.go:186 msg="amdgpu too old gfx000" gpu=0
level=WARN source=amd_linux.go:186 msg="amdgpu too old gfx000" gpu=1
```

Fixed by moving `DeviceAllow=` to device types, rather than paths.
