From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Mon, 28 Oct 2024 16:23:45 +0000
Message-ID: <351158.rc1819370331@nixpkgs.nixlore.dev>
In-Reply-To: <351158.rc1818112850@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.rc1818112850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r1819370331
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -44,6 +44,49 @@ let
> [...]
> +
> +      validMinorVersions =
> +        if patternIndex == 0
> +        then []
> +        else (lib.elemAt versionPatterns (patternIndex - 1)).minor;
> +
> +      correctMinorVersion = lib.elem minorVersion validMinorVersions;
> +      notNewerThanNixpkgs = lib.versionAtLeast trivial.release version;

`system.stateVersion` was added in d166c854b6ecfd9ada520439b06f7eb9e3e4be7c and its first valid value was actually, uh… 15.07(!). So you can omit the earlier releases but have to account for past schedule drift. Looking at `git log -p .version`, you also need 21.03, 17.10 (though this only existed for about 20 minutes, so you can probably omit it), 15.08, and 15.06. (There were actually also 15.05, 15.04, 14.11 (looks like 14.12 never existed on `master`?), 14.10, and 14.02, but as I said those predate `stateVersion`.)
