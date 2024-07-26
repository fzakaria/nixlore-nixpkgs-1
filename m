From: "ryanseipp" <ryanseipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Fri, 26 Jul 2024 00:08:26 +0000
Message-ID: <283430.c2251606499@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2251606499
X-GitHub-Login: ryanseipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize artifacts from the restore hook aren't available in the install hook, so we can't build during `dotnet pack` as we don't have the dependencies downloaded. I do have something working though, but I'm unsure what else it could break.

If `packNupkg` is set, we can omit the population of `runtimeIdFlagsArray` in `dotnet-build-hook.sh` and `dotnet-install-hook.sh`, and pack completes successfully.
