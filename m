From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Mon, 09 Dec 2024 22:55:52 +0000
Message-ID: <303597.c2529711353@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2529711353
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> progress

I don't know exactly what your situation is, but I'm not aware of anyone working on macOS virtualization stuff. As far as I can tell, it works.

If I guessed the version right, that error is from [here](https://github.com/qemu/qemu/blob/v9.1.2/accel/hvf/hvf-accel-ops.c#L327), suggesting a simple inability to initialize, probably because virtualization is just not available.
Are these macOS builders running in VMs by any chance? That seems like the most plausible reason for not having virtualization at the macOS level: no _nested_ virtualization.
If that's the case, and the hardware runs Linux with KVM virtualization, could you add `vmx` to the qemu cpu? Maybe something like `host,vmx=on`.
Does this also happen for `aarch64-darwin` VM tests? I don't have a suggestion for arm, so I hope not.


> `hydraPlatforms = [];` or something

sgtm if `vmx` doesn't work out.
