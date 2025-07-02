From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_nvprof: missing nvprof.lib in rpath of nvprof and children processes
Date: Wed, 02 Jul 2025 20:21:09 +0000
Message-ID: <342553.c3029216300@nixpkgs.nixlore.dev>
In-Reply-To: <342553@nixpkgs.nixlore.dev>
References: <342553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342553#issuecomment-3029216300
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, by overriding the package:
```
(cuda_nvprof.overrideAttrs (prevAttrs: {
  appendRunpaths = [ "${placeholder "lib"}/lib" ] ++ prevAttrs.appendRunpaths;
}))
```
