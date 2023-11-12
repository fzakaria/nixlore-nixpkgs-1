From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sun, 12 Nov 2023 23:50:25 +0000
Message-ID: <266099.rc1390510843@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390510843
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,184 @@
> [...]
> +    ln -s ${pin.lodepng} build/_deps/lodepng-src
> +    ln -s ${pin.qhull} build/_deps/qhull-src
> +    ln -s ${pin.tinyobjloader} build/_deps/tinyobjloader-src
> +    ln -s ${pin.tinyxml2} build/_deps/tinyxml2-src
> +    ln -s ${pin.marchingcubecpp} build/_deps/marchingcubecpp-src
>    '';
>  
> +  passthru.pin = { inherit (pin) lodepng eigen3 abseil-cpp; };

```suggestion
  passthru = { inherit pin; };
```
any reason not to just pass all of `pin`?
