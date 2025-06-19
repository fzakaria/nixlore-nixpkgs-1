From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 4.2.0 -> 5.0.0
Date: Thu, 19 Jun 2025 04:32:29 +0000
Message-ID: <417790.c2986564682@nixpkgs.nixlore.dev>
In-Reply-To: <417790@nixpkgs.nixlore.dev>
References: <417790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417790#issuecomment-2986564682
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: `aider-chat-playwright` -> `playwright-webkit` -> `libxml2`.

I will take a look later

```console
› nix log /nix/store/5g1xc68iigh52l4hsnlz15zbw9640xc0-playwright-webkit.drv | tail -n 10
    libwayland-server.so.0 -> found: /nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib
    libwpe-1.0.so.1 -> found: /nix/store/c9p8gwmc5xxcj4zwlipqwyw3mbdran2l-playwright-webkit/minibrowser-wpe/lib
    libwayland-egl.so.1 -> found: /nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib
    libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
setting RPATH to: /nix/store/kkhpr3czmwf9a16bcz14n3i9b83lgmzc-libepoxy-1.5.10/lib:/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib:/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib:/nix/store/c9p8gwmc5xxcj4zwlipqwyw3mbdran2l-playwright-webkit/minibrowser-wpe/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/c9p8gwmc5xxcj4zwlipqwyw3mbdran2l-playwright-webkit/minibrowser-wpe/bin/.MiniBrowser-wrapped
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/c9p8gwmc5xxcj4zwlipqwyw3mbdran2l-playwright-webkit/minibrowser-wpe/lib/libWPEWebKit-2.0.so.1.6.0
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
