From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepgram-sdk: init at 3.1.7
Date: Tue, 05 Mar 2024 11:07:45 +0000
Message-ID: <293287.rc1512643002@nixpkgs.nixlore.dev>
In-Reply-To: <293287.rc1512556965@nixpkgs.nixlore.dev>
References: <293287@nixpkgs.nixlore.dev> <293287.rc1512556965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293287#discussion_r1512643002
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepgram-sdk/default.nix b/pkgs/development/python-modules/deepgram-sdk/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "deepgram-sdk";
> +  version = "3.1.7";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";
> +
> +  doCheck = false;

I'm not sure, not getting what was failing to reproduce today and I'm actually getting a pythonRuntimeDepsCheck failure today on one module - I might've been working in a polluted environment. Let me leave this here while I PR an update for typing-extensions and then see how this builds and checks against that?
