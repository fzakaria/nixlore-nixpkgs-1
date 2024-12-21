From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 12:40:06 +0000
Message-ID: <367042.rc1894618259@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894603917@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894603917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894618259
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.4.2";
> +in
> +
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "Dark-Alex-17";
> +    repo = pname;

It should be string, I apologize for the typo. My point is we should not reuse `pname` anywhere else (unless it's a composite package requiring pname in its steps), as it would break the build if pname is overriden.
