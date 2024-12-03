From: "MikaelElkiaer" <MikaelElkiaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Tue, 03 Dec 2024 13:54:16 +0000
Message-ID: <358533.c2514624972@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2514624972
X-GitHub-Login: MikaelElkiaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance you can get a full trace (`--show-trace`) of the evaluation error? It sounds like something else in your environment is using the insecure SDKs.

Ahh yes, `--show-trace` revealed the actual culprit.
[roslyn-ls](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ro/roslyn-ls/package.nix#L95) depends on these packages I was marking insecure - felt like bit of a curveball until seeing the extended log output.
Thanks a bunch @corngood! - and sorry for the confusion.
