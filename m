From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: julia.withPackages
Date: Wed, 04 Sep 2024 06:38:17 +0000
Message-ID: <339445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339445
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I'm developing a Julia project. I've used this flake for a couple of weeks without problems

```nix
{

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        juliaPackages = [ "CairoMakie"
                          "MarketData"
                          "DSP" ];
        juliaDevPackages = [ "BenchmarkTools"
                             "Debugger"
                             "Documenter"
                             "LiveServer"
                             "PkgTemplates"
                             "Revise"
                             "Symbolics"
                             "Test" ];
      in {
        # nix develop
        devShells.default = pkgs.mkShell {
          packages = [
            (pkgs.julia.withPackages
              (juliaPackages ++ juliaDevPackages))
          ];
        };
      });
}
```

As of today, when I run `nix develop` I get the following error

```bash
$ nix develop
error: builder for '/nix/store/rrdqsl8hb9wv5f8wlvzsjfqh7s5nylx6-MKL.v2024.1.0.x86_64-linux-gnu.tar.gz.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/JuliaBinaryWrappers/MKL_jll.jl/releases/download/MKL-v2024.1.0+0/MKL.v2024.1.0.x86_64-linux-gnu.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >  15  190M   15 30.0M    0     0   957k      0  0:03:24  0:00:32  0:02:52 2015k
       > curl: (92) HTTP/2 stream 1 was not closed cleanly: PROTOCOL_ERROR (err 1)
       > error: cannot download MKL.v2024.1.0.x86_64-linux-gnu.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/rrdqsl8hb9wv5f8wlvzsjfqh7s5nylx6-MKL.v2024.1.0.x86_64-linux-gnu.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/4skzs54584agfiizhm8pdcjz14k6pgi3-MKL.drv' failed to build
error: 1 dependencies of derivation '/nix/store/06izkkxaqhp0b0617b1bxpdj56yqm8k2-Overrides.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zqga0zw8g36xp0sd80z6kv4w7wh8af7a-julia-1.10.4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kb38pm6b715sp905r56302jd8fic68cw-nix-shell-env.drv' failed to build
```

Note that using a browser I can successfully download the file `https://github.com/JuliaBinaryWrappers/MKL_jll.jl/releases/download/MKL-v2024.1.0+0/MKL.v2024.1.0.x86_64-linux-gnu.tar.gz`.

### Notify maintainers

@NickCao @thomasjm 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.4469.6e99f2a27d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(beffa): `""`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339445
