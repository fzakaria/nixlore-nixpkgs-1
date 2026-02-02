From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Mon, 02 Feb 2026 02:17:15 +0000
Message-ID: <294088.c3832566082@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-3832566082
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been open for a while, just wanted to say I'm seeing these hangs locally on `aarch64-darwin` as well with `dotnet-stage0-vmr-8.0.23` and `dotnet-vmr-9.0.12` (not sure the exact derivation paths).

I think this is responsible for most of the `aarch64-darwin` failures on Hydra, although at least a couple are unrelated:

- `LLVM ERROR: IO failure on output stream: No space left on device`:
  - `dotnet-aspnetcore.aarch64-darwin` <https://hydra.nixos.org/build/320776586>
  - `dotnet-aspnetcore_8.aarch64-darwin` <https://hydra.nixos.org/build/320776588>
  - `dotnet-ef.aarch64-darwin` <https://hydra.nixos.org/build/320803833>
  - `dotnet-outdated.aarch64-darwin` <https://hydra.nixos.org/build/320776601>

Timeouts:
- `aspnetcore_9.aarch64-darwin` <https://hydra.nixos.org/build/320776589>
- `dotnet-repl.aarch64-darwin` <https://hydra.nixos.org/build/320776637>
- ...

(Sorry I got bored categorizing these, but that's some of em.)
