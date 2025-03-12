From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: drop SDL dependency
Date: Wed, 12 Mar 2025 00:57:28 +0000
Message-ID: <389124.c2716100250@nixpkgs.nixlore.dev>
In-Reply-To: <389124@nixpkgs.nixlore.dev>
References: <389124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389124#issuecomment-2716100250
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah this is fine. But also maybe let’s just unconditionally skip the demos? I’m really sceptical anyone cares about them and it bloats FFmpeg’s closure and it really does not seem worth it to do split outputs here.
> 
> I don’t think we need to patch `SDL_CFLAGS` etc.; we can just override them in `makeFlags`. Just patching `install` should suffice.

not offering the demos is valid. however, we need to patch away the SDL_CFLAGS because otherwise `pkg-config` crashes and the build fails.
