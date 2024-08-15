From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Thu, 15 Aug 2024 18:44:06 +0000
Message-ID: <334826.c2291976644@nixpkgs.nixlore.dev>
In-Reply-To: <334826@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#issuecomment-2291976644
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does it mean that singularity is trying to "insert base environment", and why?

I still need to check that out.

Still,

```
chmod /tmp/disk/build-temp-577913542/rootfs/.singularity.d/runscript: operation not permitted
```

Suggests that the error happens when SingularityCE tries to `chmod` the `.singularity.d/runscript` and experiences permission denial. This is because it is a symbolic link to the container Nix store in the current implementation.

This PR makes it a regular file instead of a symbolic link. If that is not enough, we could add a `chmod u+w` line.
