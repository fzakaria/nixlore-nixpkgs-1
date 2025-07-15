From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envoy: with `wasmRuntime` set to v8 (upstream default) or wasmtime fails to build
Date: Tue, 15 Jul 2025 11:17:19 +0000
Message-ID: <425065.c3073205853@nixpkgs.nixlore.dev>
In-Reply-To: <425065@nixpkgs.nixlore.dev>
References: <425065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425065#issuecomment-3073205853
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @lukegb! I'd love to learn! Let me know if you want to pair / discuss on a call too, I'm available.

> depsHash changes based on which runtime has been selected

Ah, yeah. Good point.

> the logic in the envoy derivation is not for the faint of heart.

😄 

I felt like I was getting close, but it was the transitive dependencies of wasmtime that I was struggling with and I felt like it was a fight between Nix and Bazel.

Specifically this cyclical nature of the dependencies, where there is like 3 layers of "wasmtime".

```mermaid
graph TD
    A[nixpkgs/envoy]
    B[nix_com_github_wasmtime]
    C[nix_proxy_wasm_cpp_host]
    D[bazel_wasmtime]
    E[rust_crate_wasmtime]
    F[bazel_proxy_wasm_cpp_host_BUILD_file]
    G[bazel_maybe_http_archive_GitHub_URL]
    
    A --> B
    A --> C
    B --> F
    F --> D
    C --> D
    D --> G
    C --> E
```

I've never worked with Bazel or C++, so some of my failure here is likely due to that 😄
