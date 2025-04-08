From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 17:24:11 +0000
Message-ID: <397133.c2787165921@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#issuecomment-2787165921
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the MSBuild server page, it's to avoid the cost of having to initialize the server on subsequent builds:

We do run msbuild several separate times though, at least: restore, build, publish.  I suspect it's probably _not_ helping that much though, if at all.  I'll try to measure it at some point.

Edit: there are also things like VMR which use a lot of separate builds.
