From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 07:26:10 +0000
Message-ID: <269247.rc1432346210@nixpkgs.nixlore.dev>
In-Reply-To: <269247.rc1432051135@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.rc1432051135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432346210
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srm-cuarzo/package.nix b/pkgs/by-name/sr/srm-cuarzo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (self: {
> +  pname = "srm-cuarzo";
> +  version = "0.4.0-1";
> +  rev = "v${self.version}";
> +  hash = "sha256-PWtDSBYw62sfyN2lpd7NY8SbqDrt5IN1rdLZRtDfals=";
> +
> +  src = fetchFromGitHub {
> +    inherit (self) rev hash;

It allows you to easily change them with overrideAttrs: `louvre.overrideAttrs (self: { rev = "..."; hash = "..."; })`
