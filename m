From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Tue, 23 Jul 2024 14:13:03 +0000
Message-ID: <303758.c2245373374@nixpkgs.nixlore.dev>
In-Reply-To: <303758@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#issuecomment-2245373374
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a conceptual difference between build time and run time.

The package is a built-time recipe, it exists at build time.
The NixOS module, systemd service, is a recipe for the runtime.

Things that can only exist at runtime should be passed by runtime methods.
The runtime is usually configured by NixOS/HM modules and is not part of the package.
On package level, which is the build time, it's only possible to provide a `default value` (hard-coded/patched) or the `parameter entry` for what belongs to environment.

So I wonder, are you trying to sort runtime things at package level? If you are, that won't work as expected.
For example, '/var/logs/' is something to be defined at runtime / NixOS module level.

> -DGVM_LOG_DIR=$out/var/log/gvm

At package, you can set a default value. But on runtime, if you are referencing the nix store, the reference will be invalid and read-only. If what you are adding here is a service, you need to use a NixOS module (systemd service) to configure the service and then do the pass-through of parameters.

Things like:
> -DGVMD_PID_PATH=$out/run/gvmd/gvmd.pid

Doesn't make sense. How is the `pid` going to be written at the nix store if the nix store is ready-only?

I'm no user of the application you are packaging, so I lack context. Which means, I only speak *generally*. And I rely on you to provide the specifics of such package.
