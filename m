From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: nixfmt output of nuget-to-nix
Date: Tue, 03 Dec 2024 23:08:06 +0000
Message-ID: <361579.rc1868483373@nixpkgs.nixlore.dev>
In-Reply-To: <361579.patch.597474a8f184@nixpkgs.nixlore.dev>
References: <361579@nixpkgs.nixlore.dev> <361579.patch.597474a8f184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361579#discussion_r1868483373
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -67,6 +68,7 @@ attrs
>              isExecutable = true;
>              inherit cacert;
>              nugetToNix = nuget-to-nix;
> +            nixfmt = nixfmt-rfc-style;

Not really relevant to this PR, but rather than substituting these in, would it make sense to instead set PATH using `lib.makeBinPath [ nuget-to-nix nixfmt-rfc-style ]`?
