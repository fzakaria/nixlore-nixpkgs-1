From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 20:05:30 +0000
Message-ID: <329470.rc1688649094@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688547936@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688547936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688649094
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -1,149 +1,213 @@
> [...]
> -    homepage = "https://www.digikam.org";
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +  meta = {
> +    description = "Photo management application";
> +    homepage = "https://www.digikam.org/";
> +    changelog = "${finalAttrs.src.meta.homepage}-/blob/master/project/NEWS.${finalAttrs.version}";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

I wouldn’t say *expected*; I just don’t think it’s harmful in any way, and provides some benefit. To quote @toonn [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$7tNoG-l590ubW99Vym0pJauotOcAds61hvZ9Ounr5lM?via=lossy.network&via=matrix.org&via=nixos.dev):

> I think it can only be helpful, not harmful. Don't even think the manual has to change, it says "if binary then SHOULD..." that says nothing about "if not binary," so it leaves it open to whatever the package maintainer feels like.
> Unless it's a lie of course, then it could be harmful.

As an analogy, consider licensing – we assume the best by default, so `license = lib.licenses.free;` is technically redundant, but it’s clearly more valuable to have that declaration than not, even if it has no strict semantic effect: it makes it clear that someone has thought about what licence the package is under and thinks it qualifies as FOSS. In the future, we may want to be more strict, requiring packages to list a `license` (perhaps with a treewide sweep for ones that don’t), and not assuming that packages with no licence declared are FOSS (as it has been wrong in the past); in that case, we’d be grateful for people who specified `license = lib.licenses.free;`. In my view, the exact same situation applies here, and I don’t think that’s in contradiction to what the manual says at all.
