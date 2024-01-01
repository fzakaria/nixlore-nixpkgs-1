From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.0 -> 1.8.1
Date: Mon, 01 Jan 2024 12:00:28 +0000
Message-ID: <277718.rc1439014509@nixpkgs.nixlore.dev>
In-Reply-To: <277718.rc1438904020@nixpkgs.nixlore.dev>
References: <277718@nixpkgs.nixlore.dev> <277718.rc1438904020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277718#discussion_r1439014509
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libtraceevent/default.nix b/pkgs/os-specific/linux/libtraceevent/default.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    checkInputs = [ cunit ];
>  
> +  passthru.updateScript = gitUpdater {
> +    # No nicer place to find latest release.
> +    url = "https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git";
> +    rev-prefix = "libtraceevent-";
> +  };

I see. `nix-update` works without updateScript if you manually specify the version, such as `nix-update libtraceevent --version 1.8.1`. With the updateScript, `nix-update libtraceevent -u` is sufficient.
