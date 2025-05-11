From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 12:33:39 +0000
Message-ID: <406106.rc2083512358@nixpkgs.nixlore.dev>
In-Reply-To: <406106.patch.25e32a44f52e@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.patch.25e32a44f52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083512358
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +(direwolf.override {
> +  inherit hamlibSupport gpsdSupport extraScripts;
> +}).overrideAttrs
> +  (finalAttrs: {
> +    # Next version is 1.8
> +    version = "1.8-unstable-2025-04-29";

```suggestion
    version = "1.7-unstable-2025-04-29";
```
Please review the [package versioning guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning):
- If we're tracking a commit from a repository without a version assigned, then the version attribute should be the **latest upstream version** preceding that commit, followed by `-unstable-` and the date of the fetched commit. The date must be in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) "YYYY-MM-DD" format.

That's to say, if 1.8 isn't tagged, it can't be added here.
