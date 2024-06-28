From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] batik: refactor, modernize
Date: Fri, 28 Jun 2024 07:15:28 +0000
Message-ID: <323099.rc1658266193@nixpkgs.nixlore.dev>
In-Reply-To: <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
References: <323099@nixpkgs.nixlore.dev> <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323099#discussion_r1658266193
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batik/package.nix b/pkgs/by-name/ba/batik/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchurl,
> +  jre,
> +  rhino,
> +  stripJavaArchivesHook,
> +  makeWrapper,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

Use of `finalAttrs` is preferred over `rec` if this suggestion is accepted remember to close the newly opened parenthesis (see suggestion at the end of the pacckage)
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
