From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 18:43:03 +0000
Message-ID: <380265.rc1948167617@nixpkgs.nixlore.dev>
In-Reply-To: <380265.rc1948022666@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.rc1948022666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948167617
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -4,7 +4,7 @@
>    cargo,
>    copyDesktopItems,
>    fetchFromGitHub,
> -  flutter319,
> +  flutter,

> @dasJ @gepbird Should we keep it stable for someone who override the package?

I think that's an acceptable breakage for the unstable channels, maybe not so suitable for backporting. Personally whenever I override packages, I alter its `src`, add `patches` or completely replace the package from an older or newer nixpkgs. Maybe someone applied a patch to the flutter used by rustdesk-flutter, but I think it's unlikely and we can break that.

> Anyway. It is discussed in #273534. No absolute way is provied.

In the issue you linked IIUC the author prefers explicitly defining package dependencies over "overriding" in `all-packages.nix`, and the comments went a bit off topic discussing other ideas and prototypes to solve this problem, but didn't really state their preference.

> I just want to keep it like this.

I don't have that strong of an opinion on this, if you think it's better you can keep it :)
