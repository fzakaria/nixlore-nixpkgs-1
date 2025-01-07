From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Tue, 07 Jan 2025 17:39:38 +0000
Message-ID: <363008.rc1905833993@nixpkgs.nixlore.dev>
In-Reply-To: <363008.patch.07271da986a0@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev> <363008.patch.07271da986a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#discussion_r1905833993
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -26,7 +26,15 @@ buildDotnetModule rec {
> [...]
> +  dotnetInstallFlags = [
> +    "--framework"
> +    "net8.0"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ${projectFile} ${testProjectFile} \
> +      --replace-fail '<TargetFrameworks>net8.0;net462' '<TargetFrameworks>net8.0'

Might want to add the ending tag to ensure we don't let any other SDKs pass?
