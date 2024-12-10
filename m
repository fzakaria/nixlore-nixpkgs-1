From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Tue, 10 Dec 2024 08:28:32 +0000
Message-ID: <360662.rc1877578106@nixpkgs.nixlore.dev>
In-Reply-To: <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1877578106
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,305 @@
> [...]
> +    cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +    dontWrapQtApps = true;
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      install -Dm755 ./libhook.so $out/lib/libhook.so

I encountered an issue where the SSO login is unable to invoke the browser properly.

```
/nix/store/73imdq2ph2rlc5vi4pkbyhf07wy451vr-wemeet-3.19.2.400/bin/wemeetapp 
wemeet:WemeetSatrt
Failed to create variant from json2024-12-10 08:14:03|123224827637888|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:226780032
2024-12-10 08:14:03|123224827637888|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2024-12-10 08:14:03|123224827637888|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2024-12-10 08:14:03|123224827637888|XNNReg|xnnlayerreg.cpp:866||layer map inited
2024-12-10 08:14:03|123224827637888|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:226781024
2024-12-10 08:14:03|123224827637888|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2024-12-10 08:14:03|123224827637888|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2024-12-10 08:14:03|123224827637888|XNNReg|xnnlayerreg.cpp:866||layer map inited
2024-12-10 08:14:03|123224827637888|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:224773584
2024-12-10 08:14:03|123224827637888|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2024-12-10 08:14:03|123224827637888|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
sh: symbol lookup error: /nix/store/yihijvy80b6mj8yw5j517kffrnpzyqjk-wemeet-wayland-screenshare-0-unstable-2024-11-30/lib/libhook.so: undefined symbol: XRRGetOutputInfo
sh: symbol lookup error: /nix/store/yihijvy80b6mj8yw5j517kffrnpzyqjk-wemeet-wayland-screenshare-0-unstable-2024-11-30/lib/libhook.so: undefined symbol: XRRGetOutputInfo
```

However, it seems that this is likely an upstream issue.
