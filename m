From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_7: Inconsistent behavior between `nix-shell` and `nix develop`
Date: Tue, 10 Dec 2024 10:51:35 +0000
Message-ID: <359895.c2531219615@nixpkgs.nixlore.dev>
In-Reply-To: <359895@nixpkgs.nixlore.dev>
References: <359895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359895#issuecomment-2531219615
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are not using the same nixpkgs revision for the nix-shell / nix flake. 

When I change the top of you shell.nix to:
```
{ pkgs ? import
    (
      let
        lock = builtins.fromJSON (builtins.readFile ./flake.lock);
        n = lock.nodes.nixpkgs.locked;
      in
      builtins.fetchTarball {
        url = "https://github.com/${n.owner}/${n.repo}/archive/${n.rev}.tar.gz";
        sha256 = n.narHash;
      }
    )
    { }
}:
```
I see the same behavior for both:
```console
λ nix-shell --command "bazel --batch fetch"
ERROR: Error computing the main repository mapping: MODULE.bazel expected but not found at /home/claudio/.cache/bazel/_bazel_claudio/a84840bd38331c157c77e23752c0e4d8/external/foo~/MODULE.bazel: /home/claudio/.cache/bazel/_bazel_claudio/a84840bd38331c157c77e23752c0e4d8/external/foo~/MODULE.bazel (No such file or directory)
Computing main repo mapping: 

nix-flake-bazel-issue on  main [!?] took 2s 
λ nix develop --command bazel --batch fetch
ERROR: Error computing the main repository mapping: MODULE.bazel expected but not found at /home/claudio/.cache/bazel/_bazel_claudio/a84840bd38331c157c77e23752c0e4d8/external/foo~/MODULE.bazel: /home/claudio/.cache/bazel/_bazel_claudio/a84840bd38331c157c77e23752c0e4d8/external/foo~/MODULE.bazel (No such file or directory)
Computing main repo mapping: 

```
Using a bazel with nix hacks enabled is intended to be used only inside a buildBazelPackage. Is there a problem you see with that use case?
