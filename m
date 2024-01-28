From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Sun, 28 Jan 2024 17:55:04 +0000
Message-ID: <284327.rc1468910802@nixpkgs.nixlore.dev>
In-Reply-To: <284327.patch.033d82240799@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.patch.033d82240799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1468910802
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-cli/default.nix b/pkgs/applications/audio/spotify-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  preBuild = ''
> +    export RELEASE_VERSION=${version}
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

You should add a [`mainProgram` attribute](https://github.com/NixOS/nixpkgs/blob/826ad52cfc73623af389932cb84b000f315b1211/doc/stdenv/meta.chapter.md?plain=1#L72), since there is a clear executable that we can expose via `nix run`.
