From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn-webview: init at 1.2.0
Date: Mon, 08 Apr 2024 03:01:59 +0000
Message-ID: <302409.rc1555174273@nixpkgs.nixlore.dev>
In-Reply-To: <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
References: <302409@nixpkgs.nixlore.dev> <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302409#discussion_r1555174273
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.2.0";
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://github.com/gm-vm/${pname}/releases/download/v${version}-electron/${pname}-${version}.tar.xz";

Since this is a release on Github, you should use the `fetchFromGithub` fetcher instead: https://nix.dev/tutorials/packaging-existing-software.html#fetching-source-from-github
