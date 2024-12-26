From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: 0.20.0 -> 0.22.3; voicevox-engine: 0.20.0 -> 0.22.2; voicevox-core: 0.15.4 -> 0.15.7
Date: Thu, 26 Dec 2024 16:11:33 +0000
Message-ID: <367083.c2562920881@nixpkgs.nixlore.dev>
In-Reply-To: <367083@nixpkgs.nixlore.dev>
References: <367083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367083#issuecomment-2562920881
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the dependency graph from nom:

```
┏━ Dependency Graph:
┃    ┌─ ⏸ hardcode-paths.patch waiting for 2 ⏵
┃ ┌─ ⏸ voicevox-0.22.1
┃ │              ┌─ ⏵ triton-llvm-19.1.0-rc1 (configurePhase) ⏱ 10s
┃ │           ┌─ ⏸ python3.12-triton-3.1.0
┃ │        ┌─ ⏸ python3.12-torch-2.5.1
┃ │        ├─ ⏵ python3.12-jax-0.4.28 (pytestCheckPhase) ⏱ 10s
┃ │     ┌─ ⏸ python3.12-nanobind-2.4.0
┃ │  ┌─ ⏸ python3.12-soxr-0.5.0.post1
┃ ├─ ⏸ voicevox-engine-0.22.0
┃ ⏸ review-shell
```

When I run `nix-build . -A voicevox` everything builds fine, but I have to build `triton-llvm` with `nixpkgs-review`.

I assume this is happening because `python3.12-soxr` or its deps changed in master and is not cached, right?
