From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true again
Date: Tue, 25 Mar 2025 19:26:33 +0000
Message-ID: <392928.c2752310313@nixpkgs.nixlore.dev>
In-Reply-To: <392928@nixpkgs.nixlore.dev>
References: <392928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392928#issuecomment-2752310313
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to see if
> 
> ```nix
> pkgs.hello.overrideAttrs { __structuredAttrs = true; propagatedUserEnvPkgs = [ null pkgs.bash ]; }
> ```
> 
> built output produces the correct `$out/nix-support/propagated-user-env-packages` file.
> 
> I would be curious about the result for `[ null null pkgs.bash ]` and `[ null null ]` as well.

Ok it built and only has bash interactive in it.

```
 /nix/store/63j885krhx6yc0dv8z5z5csg97ihz7hy-bash-interactive-5.2p37
```
