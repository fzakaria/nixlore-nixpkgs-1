From: "ed9w2in6" <ed9w2in6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Tue, 22 Apr 2025 23:58:03 +0000
Message-ID: <400745.rc2055059077@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054689123@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054689123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2055059077
X-GitHub-Login: ed9w2in6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,65 +1,84 @@
> [...]
> +  },
> +  releaseSrc ? fetchurl {
> +    url = "https://github.com/mas-cli/mas/releases/download/${repoRev}/mas-${version}.pkg";
> +    hash = "sha256-pT8W/ZdNP7Fv5nyTX9vKbTa2jIk3THN1HVCmuEIibfc=";
> +    name = "mas-${version}.pkg";
> +  },
> +  enableSwiftDylibFix ? false,
> +  masBuildFromSource ? false,

One more question: Is calling `fetchFromGithub` at the parameters here acceptable in nixpkgs in general?
The reason I did this here is to allow overriding, is this the right way?
