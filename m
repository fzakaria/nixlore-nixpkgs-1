From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using and documenting the module system outside NixOS
Date: Sat, 18 Nov 2023 03:53:34 +0000
Message-ID: <338959.c2324057875@nixpkgs.nixlore.dev>
In-Reply-To: <338959@nixpkgs.nixlore.dev>
References: <338959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338959#issuecomment-2324057875
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Provide tools for easily documenting a `eval-modules` result

https://git.sr.ht/~rycee/nmd should help, it uses same tools of NixOS to creates man files.



I created a [module around it](https://github.com/cruel-intentions/devshell-files/blob/master/modules/docs.nix).

My approach is: 
docs = nmd.buildModulesDocs;
 to create a 
docs.optionsDocs, 
that I convert to whatever a need, ie:
- for json, yaml, toml: I convert to json and pass yj command (there is nixpkgs converters but yj has lower closure size)
- for MD is tricky
  - pass to [Root MD](https://github.com/cruel-intentions/devshell-files/blob/master/modules/docs/markdown.nix) converter that calls
  - [Recursive MD converter](https://github.com/cruel-intentions/devshell-files/blob/master/modules/docs/asString.nix)
