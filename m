From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wgpu-native: init at 22.1.0.5
Date: Sun, 20 Oct 2024 10:02:48 +0000
Message-ID: <348084.rc1807751123@nixpkgs.nixlore.dev>
In-Reply-To: <348084.patch.1a01da569c6f@nixpkgs.nixlore.dev>
References: <348084@nixpkgs.nixlore.dev> <348084.patch.1a01da569c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348084#discussion_r1807751123
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postInstall = ''
> +    mkdir $out/include
> +    mkdir $out/include/webgpu
> +    mkdir $out/wgpu-native-meta
> +
> +    cp ./ffi/wgpu.h $out/include/webgpu
> +    cp ./ffi/webgpu-headers/webgpu.h $out/include/webgpu
> +    cp ./ffi/webgpu-headers/webgpu.yml $out/wgpu-native-meta

```suggestion
    install -Dm644 ./ffi/wgpu.h -t $out/include/webgpu
    install -Dm644 ./ffi/webgpu-headers/webgpu.h -t $out/include/webgpu
    install -Dm644 ./ffi/webgpu-headers/webgpu.yml -t $out/wgpu-native-meta
```

Not sure about the third. How is it consumed?
