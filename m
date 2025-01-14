From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Tue, 14 Jan 2025 22:08:47 +0000
Message-ID: <371569.rc1915667011@nixpkgs.nixlore.dev>
In-Reply-To: <371569.rc1913728664@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev> <371569.rc1913728664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#discussion_r1915667011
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

I was thinking instead of `(combinePackages [
  sdk_9_0
  runtime_8_0
])`, you'd just use `sdk_8_0`.  It's a little confusing, but this part is only taking the nuget packages from the sdk.  `runtime_8_0` doesn't have any nuget packages, so this is the same as just using `sdk_9_0`.

I think there are two possibilities:

1. the package only needs to target net8.0, in which case changing the above to `sdk_8_0` should work.
2. the package needs to target both net8.0 and net9.0, in which case you need to combine `sdk_8_0` and `sdk_9_0` (what's currently in the PR).

If (1) is the case, then we should be able to reduce the build closure size (100s of MiBs perhaps).
