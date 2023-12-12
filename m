From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 02:03:22 +0000
Message-ID: <273641.rc1423319627@nixpkgs.nixlore.dev>
In-Reply-To: <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1423319627
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    desktopName = "SimulIDE";
> +    genericName = "SimulIDE";
> +    categories = [ "Education" "Electronics" ];
> +  };
> +
> +in
> +  symlinkJoin {
> +    name = "${pname}_${version}-${release}";

While trying the package with `nix run`, it tries to run it with the name "simulide_0.4.15-SR10", but the name of the binary is "simulide", which results in an error. The issue is probably this name in symlinkJoin not matching the binary.
