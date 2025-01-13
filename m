From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Mon, 13 Jan 2025 19:49:35 +0000
Message-ID: <371569.rc1913728664@nixpkgs.nixlore.dev>
In-Reply-To: <371569.patch.a058588d6c65@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev> <371569.patch.a058588d6c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#discussion_r1913728664
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rz/rzls/package.nix b/pkgs/by-name/rz/rzls/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "rzls";
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    sdk_9_0
> +    // {
> +      inherit
> +        (combinePackages [
> +          sdk_9_0

Does this definitely need both 8 and 9 here?  Perhaps it will work with just SDK 9 and runtime packages from 8?
