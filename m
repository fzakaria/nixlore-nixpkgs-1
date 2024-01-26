From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 08:00:22 +0000
Message-ID: <281805.rc1467325369@nixpkgs.nixlore.dev>
In-Reply-To: <281805.r1845225032@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.r1845225032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1467325369
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dopewars/default.nix b/pkgs/games/dopewars/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "dopewars";
> +  version = "1.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "benmwebb";
> +    repo = "dopewars";
> +    rev = "86c3e8a841454440966693d571899fe4f738a4ae";

Use the version tag here, it is much cleaner than the commit hash. Using the finalAttrs pattern, it would look like this:
```suggestion
    rev = "v${finalAttrs.version}";
```
