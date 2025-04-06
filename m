From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digimend: Backport fix to enable building with Linux 6.12
Date: Sun, 06 Apr 2025 04:02:02 +0000
Message-ID: <373869.c2781206891@nixpkgs.nixlore.dev>
In-Reply-To: <373869@nixpkgs.nixlore.dev>
References: <373869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373869#issuecomment-2781206891
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SohamG The package is now unmaintained https://github.com/NixOS/nixpkgs/commit/f887c1da0452f11b3073466fe8a9afb9cd8c200f :crying_cat_face: 

For anyone else affected by this issue, now linux 6.11 being removed from the unstable branch pinning an old kernel is no longer a viable workaround. The current work around I'm using it to update digimend to the latest commit

```nix
  boot.kernelPackages = (pkgs.linuxPackagesFor pkgs.linux_latest).extend (
    final: prev: {
      digimend = prev.digimend.overrideAttrs (_attrs: {
        src = pkgs.fetchFromGitHub {
          owner = "digimend";
          repo = "digimend-kernel-drivers";
          rev = "f3c7c7f1179fc786a8e5aad027d4db904c31b42c";
          hash = "sha256-5kJj3SJfzrQ3n9r1YOn5xt0KO9WcEf0YpNMjiZEYMEo=";
        };
        # postInstall hook is not needed after
        # https://github.com/DIGImend/digimend-kernel-drivers/commit/3e41e856f38dc3ab3e2a81c2b6ee27e01a4aa245
        postInstall = "";
      });
    }
  );
```
