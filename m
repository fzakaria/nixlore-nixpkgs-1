From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-whisper: fix Darwin build
Date: Tue, 14 May 2024 17:08:35 +0000
Message-ID: <311503.rc1600384552@nixpkgs.nixlore.dev>
In-Reply-To: <311503.patch.b39a6cb3dede@nixpkgs.nixlore.dev>
References: <311503@nixpkgs.nixlore.dev> <311503.patch.b39a6cb3dede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311503#discussion_r1600384552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -26,7 +27,6 @@
>  buildPythonPackage rec {
>    pname = "whisper";
>    version = "20231117";
> -  pyproject = true;

Please keep this line, it forces a PEP517 build instead of calling setup.py.
