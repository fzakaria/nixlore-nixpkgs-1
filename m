From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csharpier: init at 0.26.4
Date: Wed, 17 Jan 2024 19:50:15 +0000
Message-ID: <272806.rc1456397040@nixpkgs.nixlore.dev>
In-Reply-To: <272806.patch.8f18726e976b@nixpkgs.nixlore.dev>
References: <272806@nixpkgs.nixlore.dev> <272806.patch.8f18726e976b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272806#discussion_r1456397040
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +  nugetSha256 = "sha256-9ieSAWulfJZz0INRf95Nz5C865sM8kffK2UGZ1NZ6Z0=";
> +
> +  meta = with lib; {
> +    description = "CSharpier is an opinionated code formatter for C#";
> +    homepage = "https://csharpier.com/";
> +    changelog = "https://github.com/belav/csharpier/blob/main/CHANGELOG.md";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

This can be dropped completely. Upstream doesn't clearly specify that they limit platforms anywhere, and `buildDotnetModule` (called through `buildDotnetGlobalTool`) handles the platforms for us.

https://github.com/NixOS/nixpkgs/blob/a5845db50b44e4cb5867babf1110d3dbe4f65687/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L93-L96

```suggestion
```
