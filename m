From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qutebrowser: reinit at 3.0.2
Date: Sat, 04 Nov 2023 11:29:01 +0000
Message-ID: <265364.rc1382376020@nixpkgs.nixlore.dev>
In-Reply-To: <265364.patch.abfb321086ad@nixpkgs.nixlore.dev>
References: <265364@nixpkgs.nixlore.dev> <265364.patch.abfb321086ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265364#discussion_r1382376020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -50,10 +51,14 @@ python3.pkgs.buildPythonApplication {
> [...]
> -    pyyaml pyqt6-webengine jinja2 pygments
> +    pyyaml (if isQt6 then pyqt6-webengine else pyqtwebengine) jinja2 pygments
>      # scripts and userscripts libs
>      tldextract beautifulsoup4
> -    readability-lxml pykeepass stem
> +    readability-lxml pykeepass
> +  ] ++ lib.optionals ((builtins.tryEval stem.outPath).success) [
> +    # error: stem-1.8.2 not supported for interpreter python3.11

That was fixed by #262813.
