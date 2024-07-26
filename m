From: "0z13" <0z13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add device-name-strategy option
Date: Fri, 26 Jul 2024 22:41:52 +0000
Message-ID: <327914.c2253601871@nixpkgs.nixlore.dev>
In-Reply-To: <327914@nixpkgs.nixlore.dev>
References: <327914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327914#issuecomment-2253601871
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the PR @0z13 and @srhb for the heads up! I think this change is fine, but was just wondering, the default is already `index`.
> 
> The description of this PR mentions "Containerd will fail to inject CDI devices if you've been using the uuid naming strategy rather than the default one". I was just wondering: is this fixing a concrete issue that has been identified on NixOS?, or what is the reason for this change?
> 
> Just trying to understand what use case we are fixing for the end user that justifies another NixOS option :)


There's no concrete NixOS issue. I had issues migrating a Kubernetes cluster to use the new nvidia-container-toolkit options, since we already had CDI devices running named by uuid. I got errors like:

```
failed to create containerd task: failed to create shim task:
OCI runtime create failed: could not apply required modification to OCI specification: 
error modifying OCI spec: failed to inject CDI devices: unresolvable CDI devices nvidia.com/gpu=GPU-c70b35b3-385f-59c5-9ca0-67ce1671859b: unknown	
```

Switching naming strategy to `uuid` in our tree works great though, so many thanks for the awesome work!

If it's general enough to justify a new option, I think is mostly up to you.  Obviously we'd appreciate the change. I'd argue that non-default (like uuid) naming strategies does have advantages in resource management and debugging, so it'd useful to expose at large.
