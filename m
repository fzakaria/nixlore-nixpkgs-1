From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Sat, 13 Jan 2024 10:14:27 +0000
Message-ID: <278187.rc1451434536@nixpkgs.nixlore.dev>
In-Reply-To: <278187.patch.17fd05594af9@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev> <278187.patch.17fd05594af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#discussion_r1451434536
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix

Can I bother you with adding optional cuda support? 🙃

I think you could just patch into https://github.com/tinygrad/gpuctypes/blob/77b94adaf8e27fa5ef7caa0bdd949bd528576d4b/gpuctypes/cuda.py#L146-L148

`_libraries["libnvrtc.so"] = "${cudaPackages.cuda_nvrtc}/lib/libnvrtc.so"`

and `libcuda.so` is `"${addDriverRunpath.driverLink}/lib/libcuda.so"` but you need to first test if it `os.path.exists` in case we're not running under NixOS
