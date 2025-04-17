From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.3.1 -> 25.4.0
Date: Thu, 17 Apr 2025 15:11:04 +0000
Message-ID: <396421.rc2049169650@nixpkgs.nixlore.dev>
In-Reply-To: <396421.rc2029970510@nixpkgs.nixlore.dev>
References: <396421@nixpkgs.nixlore.dev> <396421.rc2029970510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396421#discussion_r2049169650
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -76,14 +95,57 @@ let
> [...]
> -        x86_64-linux = "sha256-me0v+RuoleOKFRyJ7iyLTKRnV2Cz2Q1MLc/SE2sSSH8=";
> -      }
> -      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +    outputHash = "sha256-Tac2gOkdc2tzNKB3ARMfJad1MkOphudvN74gI8bGMtY=";
> +  };
> +
> +  webUi = stdenvNoCC.mkDerivation {
> +    name = "actual-server-${version}-webui";

Not sure - why is the different naming scheme needed?

I generally thought that packages should use pname + version instead of name whenever possible. If there's a reason for doing it differently I'd love to know, but as far as I can tell right now there doesn't seem to be any benefit to using `name` in this case. I'd personally stick to pname and version if possible since that is the standard practice, but I'm open to doing it differently if there's a technical reason.
