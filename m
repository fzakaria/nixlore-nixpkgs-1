From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: avoid re-adding unsupported kernel branches (4.14) in this case in updater scripts
Date: Sat, 30 Dec 2023 13:18:16 +0000
Message-ID: <277708.rc1438596853@nixpkgs.nixlore.dev>
In-Reply-To: <277708@nixpkgs.nixlore.dev>
References: <277708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277708#discussion_r1438596853
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/min-kernel-branch.txt b/pkgs/os-specific/linux/kernel/min-kernel-branch.txt
> @@ -0,0 +1 @@
> +4.19

We're never going to support custom kernels that are older than the oldest supported stable kernel, so why not just read the minimum version from the kernel.org JSON file?

That way, dropping an old kernel just means removing it from the JSON, which as we've seen is what people expect to be able to do anyway.
