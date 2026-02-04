From: "wjkoh" <wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Wed, 04 Feb 2026 06:47:18 +0000
Message-ID: <294088.c3845681468@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-3845681468
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up removing `marksman` and `pre-commit` from my flake as they were introducing the troublesome `dotnet` dependency. I've replaced them with **markdown-oxide** (a Rust-based LSP) and **Lefthook** respectively.

To ensure `dotnet` doesn't creep back in, I've added a strict enforcement check in `flake.nix`. You can verify that the configuration is clean by running:

```bash
nix flake check
```

The check works by inspecting the full dependency graph of the system closure and failing if any `.NET` runtime is found:

```nix
no-dotnet = pkgs.runCommand "check-no-dotnet" {
  nativeBuildInputs = [pkgs.gnugrep];
  exportReferencesGraph = ["graph" target];
} ''
  if grep -q "dotnet" graph; then
    echo "Error: 'dotnet' found in the closure of ${system} configuration!"
    grep "dotnet" graph
    exit 1
  fi
  touch $out
'';
```
