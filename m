From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: propagate dependencies OpenGL
Date: Tue, 10 Jun 2025 08:28:06 +0000
Message-ID: <414827.c2958156122@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827#issuecomment-2958156122
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for taking so long to get to this.
 
> Since not all MaterialX targets defined in MaterialXTargets.cmake require OpenGL/X11, it is not the responsibility of MaterialX to propagate these dependencies via find_dependency(OpenGL/X11) in their materialxConfig.cmake module.

but wouldn't we instead want to `find_package` it there just without the `REQUIRED` flag so it's non-blocking? like, if those are what actually requires these dependencies, that seems like the place to address the problem to me. otherwise, other dependents are liable to run into the same issue, and we won't know when we can remove the patch from this package (unless your pr there gets applied upstream, i suppose, which seems like it might happen). it seems like the usd guys agree and hence opened https://github.com/AcademySoftwareFoundation/MaterialX/issues/2421, right?
can you clarify why you think this is the right place to apply the patch and not in materialx?

otherwise, it looks like this approach brings us closer in line with arch, which seems fine to me, so i'll approve if you have a good reason
