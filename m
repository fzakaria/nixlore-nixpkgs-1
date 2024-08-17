From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Sat, 17 Aug 2024 21:57:25 +0000
Message-ID: <319772.rc1720839309@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1720430589@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1720430589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720839309
X-GitHub-Login: ereslibre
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

Yes exactly, and that the JSON is valid etc. I'll name the test in a more descriptive way.
