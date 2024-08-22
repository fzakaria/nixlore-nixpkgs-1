From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Thu, 22 Aug 2024 21:58:24 +0000
Message-ID: <336611.rc1727969527@nixpkgs.nixlore.dev>
In-Reply-To: <336611.r2255868472@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.r2255868472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1727969527
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wiseunpacker/default.nix b/pkgs/tools/archivers/wiseunpacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-APbfo2D/p733AwNNByu5MvC9LA8WW4mAzq6t2w/YNrs=";
> +  };
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  dotnetInstallFlags = [ "-f net8.0" ];

If we did something like `dotnetFlags = "-p:TargetFrameworks=net8.0";`, would it cut down on the dependencies?
