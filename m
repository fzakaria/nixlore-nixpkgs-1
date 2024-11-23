From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: fix wrong mainProgram; remove unused inputs
Date: Sat, 23 Nov 2024 16:29:50 +0000
Message-ID: <354680.rc1855222105@nixpkgs.nixlore.dev>
In-Reply-To: <354680.patch.5445bd068e7b@nixpkgs.nixlore.dev>
References: <354680@nixpkgs.nixlore.dev> <354680.patch.5445bd068e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354680#discussion_r1855222105
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -193,8 +191,11 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://www.cyrusimap.org";
>      description = "Email, contacts and calendar server";
> +    changelog = "https://www.cyrusimap.org/imap/download/release-notes/${
> +      lib.concatStringsSep "." (lib.take 2 (builtins.splitVersion finalAttrs.version))

```suggestion
      lib.versions.majorMinor finalAttrs.version
```
