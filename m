From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sat, 22 Feb 2025 12:42:15 +0000
Message-ID: <382594.rc1966509346@nixpkgs.nixlore.dev>
In-Reply-To: <382594.patch.6c1f4eab6450@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.patch.6c1f4eab6450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966509346
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -144,17 +123,26 @@ buildGo122Module rec {
> [...]
> -    maintainers = with maintainers; [
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    license = lib.licenses.asl20;
> +    mainProgram = "pulumi";
> +    maintainers = with lib.maintainers; [
>        trundle
>        veehaitch
> +      tie

Adding yourself as a maintainer should be in a separate commit - it's really not related to the update at all.

Some other changes in that file are also more like "modernize / refactor" and not related to the update: `with lib`, refactoring the version test, the update script.

This PR has **a lot** of lines changed, a clear separation of concerns would be good.

Since you do this in a few files, splitting this into a separate first step would still be a substantial change on its own.
