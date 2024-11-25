From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Mon, 25 Nov 2024 18:24:09 +0000
Message-ID: <358883.rc1857155220@nixpkgs.nixlore.dev>
In-Reply-To: <358883.rc1856909674@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev> <358883.rc1856909674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#discussion_r1857155220
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
> @@ -66,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall =
>      let
>        wrapperArgs = ''
> -        --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"
> +        --suffix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"

Good question, I initially thought that since this is a Python script, any dependant packages would need the same build inputs. (But that's probably how it doesn't work anyway)
