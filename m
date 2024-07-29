From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.10.0-2.24124.2 -> 4.12.0-1.24378.2
Date: Mon, 29 Jul 2024 11:36:14 +0000
Message-ID: <330683.c2255698311@nixpkgs.nixlore.dev>
In-Reply-To: <330683@nixpkgs.nixlore.dev>
References: <330683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330683#issuecomment-2255698311
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a mistake to downgrade a package from source-built to binary, especially if there's reason to expect it to be fixed upstream.
> 
> I'll take a look at the darwin problem, but if it can't be solved, I think I'd rather see a separate `roslyn-ls-bin` package added.
> 
> > On the other hand, we already rely on them when downloading nuget dependencies for any dotnet project.
> 
> I hope this will improve, but it's going to require adding add source-built dependencies to nixpkgs.

That makes sense.
I'd be grateful if you or someone more knowledgeable than me could look at the bug. It's upstream and described here: https://github.com/dotnet/roslyn/issues/73439. Maybe we could somehow solve it in nixpkgs.

I think it's not a priority for the upstream since to release packages for different architectures they most probably still use linux or windows runners but just passing different RID. Unless I'm mistaken - we can't use the same approach in nixpkgs.
