From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 17:18:30 +0000
Message-ID: <397133.c2787151723@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#issuecomment-2787151723
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I'm not against that, I just figured it's on by default for a reason. I have no idea how much performance impact it has.

According to the MSBuild server page, it's to avoid the cost of having to initialize the server on subsequent builds:

> Instead of starting the build process each time a build is requested, much of the context is cached in a long-running process so it is available to be reused by the next build.

For CI cenarios (which ours kind of is), it isn't recommended because there's no point in doing it:

> MSBuild Server is generally not helpful in CI scenarios such as Azure Pipeline builds, because pipelines typically stand up a build environment on demand for each build and then dispose of it when the build is completed.
