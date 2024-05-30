From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui: fix build on darwin
Date: Thu, 30 May 2024 15:13:10 +0000
Message-ID: <315917.rc1620928845@nixpkgs.nixlore.dev>
In-Reply-To: <315917.patch.d9ebd6bc08b9@nixpkgs.nixlore.dev>
References: <315917@nixpkgs.nixlore.dev> <315917.patch.d9ebd6bc08b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315917#discussion_r1620928845
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imtui/default.nix b/pkgs/development/libraries/imtui/default.nix
> @@ -19,7 +19,8 @@ stdenv.mkDerivation rec {
>      owner = "ggerganov";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-eHQPDEfxKGLdiOi0lUUgqJcmme1XJLSPAafT223YK+U=";
> +    fetchSubmodules = true;

If this is to fetch the pinned `imgui`, we can use `imgui.src` in the old `postPatch` (I should've done this... I even mentioned this in the release notes)
