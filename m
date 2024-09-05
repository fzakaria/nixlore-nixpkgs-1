From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 20:11:58 +0000
Message-ID: <331150.c2332549868@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332549868
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we use the source-built Avalonia from https://github.com/NixOS/nixpkgs/pull/336824 we could add this PR as a patch, otherwise there's no way to solve this without removing --no-build.

Yeah, I'm still working on this, but it's not quite ready.

We currently use about 10 different versions of avalonia (binaries, from nuget.org) in nixpkgs.  What I'd like to do is pin things to specific supported versions, build them from source, and keep them updated.

It's a big departure though, because of this insanity: https://learn.microsoft.com/en-us/nuget/concepts/dependency-resolution#lowest-applicable-version

Also, this is a bit off topic, but I recently discovered this:

https://github.com/AvaloniaUI/Avalonia/discussions/16878

It's trivial to work-around with a source-built avalonia.
