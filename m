From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] v8: mark vulnerable, move dependents to `nodejs.libv8`
Date: Thu, 15 Aug 2024 11:20:20 +0000
Message-ID: <320479.rc1718278416@nixpkgs.nixlore.dev>
In-Reply-To: <320479.patch.66deb824d635@nixpkgs.nixlore.dev>
References: <320479@nixpkgs.nixlore.dev> <320479.patch.66deb824d635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320479#discussion_r1718278416
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -83,7 +82,7 @@ let
>        };
>        mini_racer = attrs: {
>          buildFlags = [
> -          "--with-v8-dir=\"${v8}\""
> +          "--with-v8-dir=\"${nodejs.libv8}\""

Likely breaking for cross but also, this is probably not cross-compiled typically.
