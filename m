From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 01:29:48 +0000
Message-ID: <328713.c2241370502@nixpkgs.nixlore.dev>
In-Reply-To: <328713@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#issuecomment-2241370502
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While 10.3.0 just coredumps ollama, 9.4.0 manages to crash my GPU driver which required a hard reset:

```
amdgpu 0000:03:00.0: amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
amdgpu: Failed to evict process queues
amdgpu: Failed to quiesce KFD
amdgpu 0000:03:00.0: amdgpu: GPU reset begin!
amdgpu: Failed to restore process queues
amdgpu: amdgpu_amdkfd_restore_userptr_worker: Failed to resume KFD
amdgpu: Failed to quiesce KFD
```

Doesn't look like ollama wants to support that generation (RX5000 series) either: https://github.com/ollama/ollama/blob/main/docs/gpu.md#amd-radeon

I assume that we'll at least need to whitelist `/dev/kfd` and maybe `/dev/dri/renderD128`
