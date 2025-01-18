From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waypipe: failed to load libavcodec
Date: Sat, 18 Jan 2025 13:52:17 +0000
Message-ID: <374595.c2599725302@nixpkgs.nixlore.dev>
In-Reply-To: <374595@nixpkgs.nixlore.dev>
References: <374595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374595#issuecomment-2599725302
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding libgbm, it can also not be loaded at runtime.
I tested against a remote machine that doesn't have Vulkan (google-krane Chromebook with ARM Mali G72 GPU; there's panvk but it's still experimental and refuses to load unlesss you set a special environment variable):
```
[51.635618 ERR waypipe-server(19875) gbm.rs:169] Failed to load libgbm.so: libgbm.so: cannot open shared object file: No such file or directory
[52.451562 ERR waypipe-server(19884) gbm.rs:169] Failed to load libgbm.so: libgbm.so: cannot open shared object file: No such file or directory
```

Waypipe still works, but without Vulkan or libgbm it cannot use DMABUF.

Waypipe 0.9.2 used to dynamically link against libgbm, and also had it in its RUNPATH.

I added `libgbm` to the `runtimeDependencies`. I also replaced `mesa` with it in the `buildInputs` as waypipe only depends on libgbm.

I also noticed that https://github.com/NixOS/nixpkgs/pull/374615 broke the loading of Vulkan libraries, because autoPatchelfHook was removed.

I will open a PR
