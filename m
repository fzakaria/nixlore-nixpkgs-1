From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages, ollama: lib.optional never actually evaluates to true
Date: Fri, 09 May 2025 02:27:09 +0000
Message-ID: <405415.c2864908482@nixpkgs.nixlore.dev>
In-Reply-To: <405415@nixpkgs.nixlore.dev>
References: <405415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405415#issuecomment-2864908482
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! Given a clr with specific GPU sets eval fails:

```
$ nix eval .#pkgs.ollama-rocm 
       error: expected a Boolean but found a list: [ "gfx908" "gfx90a" "gfx1030" ]
       at /nix/store/cqzrpxbc3hlsmlqxw3ghfph9q05zxr0f-source/pkgs/by-name/ol/ollama/package.nix:158:38:
          157|     }
          158|     // lib.optionalAttrs (enableRocm && (rocmPackages.clr.localGpuTargets or false)) {
             |                                      ^
          159|
```
