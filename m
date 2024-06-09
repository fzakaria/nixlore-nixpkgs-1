From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 09 Jun 2024 15:43:28 +0000
Message-ID: <315409.rc1632326660@nixpkgs.nixlore.dev>
In-Reply-To: <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1632326660
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ossia-score";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossia";
> +    repo = "score";
> +    rev = "fd8efedb29be05ce3b7ea067fdfdcae6537ebb47";

This doesn't seem to be on the 3.2.0 tag: https://github.com/ossia/score/commit/ea4e943c6f7819824a24b4de5226b6c822debd06

If there are some upstream changed that we need, we can add them through patching, for example like this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/waylandpp/default.nix#L28-L38
