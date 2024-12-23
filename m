From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dotnet run` does not work without FHS with SDK 9 and net8.0 target
Date: Mon, 23 Dec 2024 01:12:21 +0000
Message-ID: <367026.c2558713601@nixpkgs.nixlore.dev>
In-Reply-To: <367026@nixpkgs.nixlore.dev>
References: <367026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367026#issuecomment-2558713601
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Long term I can think of a couple of options:
> - modify the SDK to patch any nuget packages after installation
> - modify the SDK to find 'installed' packages automatically

I'd say those are out of scope. Having to modify the SDK would involve us having to pretty much maintain a fork (I'd consider a set of patches a fork given how substantial they'd have to be) of it and modify I don't know how many code paths.
Not to mention how it should react when the ELFs contained within packages need some library that isn't in the nix store or when there are multiple candidates for a given library. We can't just do an `autoPatchelf` here since there's no `buildInputs` nor `nativeBuildInputs`.

The guidance in this case is to use `nix-ld` just like it is done in Java and Node.js in NixOS when packages with native binaries are involved.
