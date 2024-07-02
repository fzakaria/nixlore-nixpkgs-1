From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.jaxlib: shouldn't force symlinkJoins into RUNPATH
Date: Tue, 02 Jul 2024 01:50:06 +0000
Message-ID: <323619.c2201652667@nixpkgs.nixlore.dev>
In-Reply-To: <323619@nixpkgs.nixlore.dev>
References: <323619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323619#issuecomment-2201652667
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why are they expensive to store? isn't it just a hierarchy of lightweight symlinks?

Because they reference potentially unused dependencies, preventing their garbage collection and pulling them into images. If there was a static archive in the inputs, it'll be always be pulled in by the outputs.
