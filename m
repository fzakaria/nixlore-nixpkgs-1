From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: set default_both_libraries for meson in makeStaticLibrary
Date: Sat, 02 Nov 2024 15:19:15 +0000
Message-ID: <352934.c2453021133@nixpkgs.nixlore.dev>
In-Reply-To: <352934@nixpkgs.nixlore.dev>
References: <352934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352934#issuecomment-2453021133
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update for anyone running into problems with `both_libraries` on static:

If the `both_libraries` target is set as `install : true`, then it will always build the shared library. This is incompatible with the static build environment.

I've solved the issue by replacing it with a plain `library` target, so it will only build the artifact that fits the build environment:
https://github.com/NixOS/nixpkgs/blob/9c0757d4af72dc509fe85873ebe6f9083401934e/pkgs/by-name/co/composefs/package.nix#L40-L41
