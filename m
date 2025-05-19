From: "dhwisema" <dhwisema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre-web: kobo support broken
Date: Mon, 19 May 2025 20:04:40 +0000
Message-ID: <405974.c2892140988@nixpkgs.nixlore.dev>
In-Reply-To: <405974@nixpkgs.nixlore.dev>
References: <405974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405974#issuecomment-2892140988
X-GitHub-Login: dhwisema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know a workaround already exists but since kobo support is listed as an optional feature you can look at the optional requirements.txt and do something like in your services.calibre-web config.

package = pkgs.calibre-web.overrideAttrs ({ propagatedBuildInputs ? [ ], ... }: {
    propagatedBuildInputs = propagatedBuildInputs ++ [ pkgs.python312Packages.jsonschema ];});
