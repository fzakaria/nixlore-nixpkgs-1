From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 08:02:44 +0000
Message-ID: <404233.rc2447136421@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2447136421
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -38,7 +38,10 @@ rec {
>  
>      :::
>    */
> -  toGNUCommandLineShell = options: attrs: lib.escapeShellArgs (toGNUCommandLine options attrs);
> +  toGNUCommandLineShell =
> +    lib.warn

Based on commits 3aefc14acace ("lib.attrsets: remove deprecated names"), 92aa5dc19052 ("lib: remove lib.options.mkPackageOptionMD"), and db45f2b770df ("lib: remove mapAttrsFlatten after a year"), it seems the Nixpkgs convention is to immediately deprecate functions with `lib.warn`. Would it not be better to introduce grace periods for stable branches, and trigger warnings for unstable branches:

| Previous Stable Branch | Current Stable Branch  | Current Unstable Branch | Upcoming Unstable Branch           |
|------------------------|------------------------|-------------------------|------------------------------------|
| 24.11                  | 25.05                  | 25.11                   | 26.05                              |
| Do not trigger warning | Do not trigger warning | Trigger warning         | Trigger warning once branch exists |

Since backporting deprecations to stable branches may very take long, or may never happen, this avoids stable branch users from seeing inconsequential warnings that may have already been resolved in unstable branches. This should only be used for functionally equivalent deprecations, like aliasing.

What about:

```suggestion
    lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511)
```

The same would apply to the `toGNUCommandLine = lib.warn` below.
