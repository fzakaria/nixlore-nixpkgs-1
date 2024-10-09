From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet restore fails when building a package with dotnet lockfiles
Date: Wed, 09 Oct 2024 19:00:31 +0000
Message-ID: <347310.c2403156921@nixpkgs.nixlore.dev>
In-Reply-To: <347310@nixpkgs.nixlore.dev>
References: <347310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347310#issuecomment-2403156921
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin big thanks for the reproduction repo, I see your error.

However it is caused by a different PR: https://github.com/NixOS/nixpkgs/pull/343837 (2c97d67f62326476785189e226bfa7bdb27bfd7b)

To reproduce it on the first bad commit:
`nix shell github:anpin/restore-with-lock --override-input nixpkgs github:NixOS/nixpkgs/2c97d67f62326476785189e226bfa7bdb27bfd7b`
First error is: `error NU1403: Package content hash validation failed for Argu.6.2.4. The package is different than the last restore.`

Going back one nixpkgs commit, that error message changes:
`nix shell github:anpin/restore-with-lock --override-input nixpkgs github:NixOS/nixpkgs/4f47ddf1d781e902441bc642ae018f39b3b3117a`
Error is: `ln: failed to create symbolic link '/build/nuget.XR72Ot/fallback/microsoft.aspnetcore.app.runtime.linux-x64/8.0.8': File exists`

The "File exists" error was introduced in the same commit where I have this issue, d3ca5027fabc6f3c8df7849fcbb7afaa3903c17b. To reproduce it you need to run `nix run .#make-deps` and `nix build` (as in your previous comment) using the specific nixpkgs commit. For some reason just going into a devshell like previously won't error out.
And with the previous commit, 7402aa90cff52a03f14e680346fa4038a1e17e93, your demo app builds without issues.
