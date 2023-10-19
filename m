From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix darwin build, fix hash
Date: Thu, 19 Oct 2023 12:10:03 +0000
Message-ID: <261998.rc1365407212@nixpkgs.nixlore.dev>
In-Reply-To: <261998.patch.29441c4a4722@nixpkgs.nixlore.dev>
References: <261998@nixpkgs.nixlore.dev> <261998.patch.29441c4a4722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261998#discussion_r1365407212
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -142,6 +141,8 @@ let
>                  pydantic
>                ] ++ lib.optionals stdenv.isDarwin [
>                  py.pkgs.appdirs
> +              ] ++ lib.optionals (stdenv.isDarwin == false) [

```suggestion
              ] ++ lib.optionals (!stdenv.isDarwin) [
```
