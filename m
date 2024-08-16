From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Fri, 16 Aug 2024 22:50:27 +0000
Message-ID: <319772.rc1720428589@nixpkgs.nixlore.dev>
In-Reply-To: <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720428589
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
> @@ -0,0 +1,158 @@
> [...]
> +      in
> +      pkgs.dockerTools.buildImage {
> +        name = "cdi-test";
> +        tag = "latest";
> +        config = {
> +          Cmd = [ "${testCDIScript}/bin/test-cdi" ];
> +          Env = [
> +            "LD_LIBRARY_PATH=${unfreeAndInsecurePkgs.linuxPackages.nvidia_x11}/lib:${lib.getLib unfreeAndInsecurePkgs.openssl_1_1}/lib"

Getting the unfree stuff into the CI is tricky, but thankfully there's no need: you can build the open driver instead
