From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Fri, 16 Aug 2024 22:53:47 +0000
Message-ID: <319772.rc1720430589@nixpkgs.nixlore.dev>
In-Reply-To: <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720430589
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
> @@ -0,0 +1,158 @@
> [...]
> +    testScript = ''
> +      start_all()
> +
> +      with subtest("Generate the CDI spec (empty) for a machine with no Nvidia GPU"):
> +        no_nvidia_gpus.wait_for_unit("nvidia-container-toolkit-cdi-generator.service")
> +        no_nvidia_gpus.succeed("cat /var/run/cdi/nvidia-container-toolkit.json | jq")
> +
> +      with subtest("Generate the CDI spec for a machine with an Nvidia GPU"):

Looking at the test, I suppose what it ensures is that `podman` as ran with `--device=...` does read the spec from the expected location... I didn't quite get that idea from the test name
