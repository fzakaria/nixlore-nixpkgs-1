From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add publish and web tests
Date: Sat, 09 Mar 2024 15:33:49 +0000
Message-ID: <294070.c1986887332@nixpkgs.nixlore.dev>
In-Reply-To: <294070@nixpkgs.nixlore.dev>
References: <294070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294070#issuecomment-1986887332
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, so your SDK isn't even building.

> /build/MSBuildTempnixbld/tmpd37d9e1d7e4a4139a377bd0b505f6637.exec.cmd: line 2: /build/dotnet-9.0.0-preview.1.24080.9/src/aspnetcore/artifacts/sb/package-cache/microsoft.netcore.app.crossgen2.linux-x64/9.0.0-preview.1.24080.9/tools/crossgen2: cannot execute: required file not found

Usually this has to do with the crossgen executable not being patched.

It seems to be failing on hydra too.  I'll see if I can reproduce it.
