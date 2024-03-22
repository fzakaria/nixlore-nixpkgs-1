From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Fri, 22 Mar 2024 16:38:13 +0000
Message-ID: <297556.c2015476993@nixpkgs.nixlore.dev>
In-Reply-To: <297556@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#issuecomment-2015476993
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What if we just don't hard-code the java dependency into the package? Maybe we should let the java executable come from the user environment?
> 
> That is a surprising suggestion for a Nix package. Packages are intended to be reproducible and explicitly declare all dependencies, so that sounds like the opposite direction we would want to go in. Especially considering there seems to be an option to make it more reproducible.
> 
> Is there a reason you think that would be the right approach in this case?
> 
> > I don't use this program, so if you have an idea for a better solution, I think you should open a PR for it.
> 
> I will add it to my list and look into that at some point soon.
> 
> I think you should probably close this MR. It doesn't seem to be a solution to the problem, or at least not a general solution. It will work for some people, and break the package for other people. The real solution is to declare and pin the dependencies that are currently coming from the environment (e.g. gradle)

IIRC there are other language servers inside nixpkgs which always try to use the environment. I believe this is more correct than trying to force it to use a version of java which the user might not have. For example, let's say we force it to use `jdk19` but we're working on a project with `jdk17`, we will almost certainly have the `java` command in out `$PATH`, however because it's patched to use `jdk19` it uses the newer java, which differs from the user's environment. I know it's not nix-y, but I think it's more correct.
