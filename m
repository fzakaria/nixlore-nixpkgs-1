From: "LichHunter" <LichHunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: async-profiler-2.9
Date: Sat, 16 Mar 2024 12:59:25 +0000
Message-ID: <295642.c2001980182@nixpkgs.nixlore.dev>
In-Reply-To: <295642@nixpkgs.nixlore.dev>
References: <295642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295642#issuecomment-2001980182
X-GitHub-Login: LichHunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to apply temporary fix
I've created an overlay to use jdk19 instead of jdk21 that is used by default but I think in future async-profiler needs to be upgraded as there is a version 3 in git repo and repo link is now a bit different
Just in case some one will need it.
Here is an overlay
```
#this should be temporary as for now default jdk is 21 and it deprecated source 7
self: super: {
  async-profiler = super.async-profiler.override {jdk=super.jdk19;};
}
```
And here is snippet from flake.nix
```
    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
      };
      overlays = [
        emacs-overlay.overlay
        nur.overlay
        (import ./my-overlays.nix)
      ];
    };
```
