From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: NixOS-only high detector CPU usage when Coral is present
Date: Wed, 12 Feb 2025 08:19:49 +0000
Message-ID: <381280.c2652961861@nixpkgs.nixlore.dev>
In-Reply-To: <381280@nixpkgs.nixlore.dev>
References: <381280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381280#issuecomment-2652961861
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flamegraph with all threads recorded with this command (note `dwarf` does not have Python funcs):

```
timeout 10s perf record --call-graph dwarf -g -o ~/perf.data -p 1575213 -t 1575213 -t 1575216 -t 1575217 -t 1575220 -t 1575221 -t 1575222 -t 1575227 -t 1575228 -t 1575567 -t 1575598 -t 1575599 -t 1575600 -t 1575601 -t 1575602 -t 1575603 -t 1575604 -t 1575605 -t 1575606 -t 1575607 -t 1575608 -t 1575609 -t 1575613 -t 1979121 -t 2303345
```

![Image](https://github.com/user-attachments/assets/65e79803-5dff-4ac0-9c25-76fbfc9fa458)

[flamegraph-allthreads-dwarf.svg.txt](https://github.com/user-attachments/files/18764395/flamegraph-allthreads-dwarf.svg.txt)
