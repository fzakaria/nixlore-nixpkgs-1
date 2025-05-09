From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Fri, 09 May 2025 14:03:39 +0000
Message-ID: <405282.c2866677877@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2866677877
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of exposing mkWrapper, couldn't we modify it so you can override the unwrapped package it uses using `lib.makeOverridable` or something similar?

I don't know about other runtimes, but exposing the internals of the .NET subsystem feels like a non-goal to me, our job should be to provide the .NET SDK, runtime as well as build infrastructure for it, not tools to package your own .NET binaries.

Edit: also, like mentioned previously, using `.override` in the unwrapped package is not the right way to do it, instead if we were to do anything like this, we should expose `buildDotnetSdk` or something similar instead.
