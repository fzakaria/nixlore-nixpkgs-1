From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 01:32:36 +0000
Message-ID: <406740.c2899650544@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#issuecomment-2899650544
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: Cost of `evalModules` with multiple small&scattered definitions v. few large definitions:

```bash
❯ hyperfine --warmup=1 'nix eval -f pkgs/development/cuda-modules/db config --json'
Benchmark 1: nix eval -f pkgs/development/cuda-modules/db config --json
  Time (mean ± σ):      2.442 s ±  0.067 s    [User: 2.018 s, System: 0.398 s]
  Range (min … max):    2.342 s …  2.584 s    10 runs
❯ nix build -f . tests.cuda.db --print-out-paths | xargs cat | jq > cuda.json
❯ hyperfine --warmup=1 "nix eval -f pkgs/development/cuda-modules/db config --json --arg manifests '[ ]' --arg extraModules 'with import ./lib; [ (importJSON ./cuda.json) ]'"
Benchmark 1: nix eval -f pkgs/development/cuda-modules/db config --json --arg manifests '[ ]' --arg extraModules 'with import ./lib; [ (importJSON ./cuda.json) ]'
  Time (mean ± σ):     756.4 ms ±  32.6 ms    [User: 615.6 ms, System: 132.5 ms]
  Range (min … max):   711.9 ms … 810.4 ms    10 runs
```
