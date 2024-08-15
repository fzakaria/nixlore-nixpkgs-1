From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Thu, 15 Aug 2024 17:33:54 +0000
Message-ID: <334826.c2291822623@nixpkgs.nixlore.dev>
In-Reply-To: <334826@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#issuecomment-2291822623
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the runscript writeable doesn't sound unreasonable per se (e.g. I imagine we could one day with to have a hook to extend it with some information that's only available at build time, not eval time), but is this the right approach to address the original issue?

```
INFO:    Inserting Singularity configuration...
FATAL:   While performing build: packer failed to pack: while inserting base environment: build: failed to make environment files: chmod /tmp/disk/build-temp-577913542/rootfs/.singularity.d/runscript: operation not permitted
[    4.385199] reboot: Power down
```


What does it mean that singularity is trying to "insert base environment", and why?
