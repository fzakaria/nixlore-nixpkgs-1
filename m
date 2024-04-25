From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: support wayland
Date: Thu, 25 Apr 2024 16:09:10 +0000
Message-ID: <306362.rc1579766842@nixpkgs.nixlore.dev>
In-Reply-To: <306362.patch.6f1a36192557@nixpkgs.nixlore.dev>
References: <306362@nixpkgs.nixlore.dev> <306362.patch.6f1a36192557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306362#discussion_r1579766842
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -33,6 +35,9 @@ mkDerivationWith python3.pkgs.buildPythonApplication {
>  
>    buildInputs = [
>      gtk3
> +  ] ++ lib.optionals stdenv.isLinux [

Better, use a Boolean flag `waylandSupport`, default `stdenv.isLinux`.
