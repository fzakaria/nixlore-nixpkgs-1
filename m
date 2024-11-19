From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 20:00:34 +0000
Message-ID: <357152.c2486633683@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486633683
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok looking at the description on [`disk_cache_has_key`](https://gitlab.freedesktop.org/mesa/mesa/-/blob/mesa-24.2.5/src/util/disk_cache.c?ref_type=tags#L651), I suspect that you are hitting a [FORTIFY_SOURCE](https://www.gnu.org/software/libc/manual/html_node/Source-Fortification.html) guard statement, resulting in a SIGABRT.

I suspect this is related to [`util/disk_cache: enable Mesa-DB disk cache by default`](https://gitlab.freedesktop.org/mesa/mesa/-/commit/bd4fbdf510ffbd54f3f9f1eb25e3dee09b3ef00c) which was added in mesa 24.2. Could you try the following configuration to try disabling this feature?

```nix
    environment.variables.MESA_DISK_CACHE_MULTI_FILE = "1";
    services.xserver.displayManager.importedVariables = [ "MESA_DISK_CACHE_MULTI_FILE" ];
```

Not sure the last part is required, it depends on where the `Xwayland` process gets executed.
