From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] package-assistant: init at 0.9.0
Date: Fri, 15 Nov 2024 18:19:53 +0000
Message-ID: <356232.rc1844287483@nixpkgs.nixlore.dev>
In-Reply-To: <356232.patch.01314bcc6a80@nixpkgs.nixlore.dev>
References: <356232@nixpkgs.nixlore.dev> <356232.patch.01314bcc6a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356232#discussion_r1844287483
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-assistant/package.nix b/pkgs/by-name/pa/package-assistant/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "package-assistant";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "patryk-s";
> +    repo = pname;
> +    rev = version;

`"refs/tags/${version}` is better, as that is safe if there were to be a similarly named branch
