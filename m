From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 15:57:23 +0000
Message-ID: <395559.c2776265705@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776265705
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any downside to use `subPackages = [ "cmd/jjui" ];`? It seems to make the package build faster for me.
> 
> Very good question. I'm not one of the maintainers and have very limited familiarity with go, so I'm not comfortable making that change.
> 
> It certainly builds faster and in a (very short) test it seems to work just fine.

While I am not all that familiar with Go either, this restricts the built packages to only the specified ones. Therefore, it builds faster as it does not need to search the downloaded source code for all packages and build them, e.g., `./test, ./internal/.../test` etc. And as such, I think that having the `buildGoModule` do its work is preferable, even though it may build slower. Not specifying the subpackages to build explicitly is the "defensive" and better approach, in my opinion. This prevents us from forgetting to specify new subpackages, if there are any, and informs us about potential build failures in them in the future as well. Hence, I would suggest not adding unnecessary restrictions to the `buildGoModule` function.
