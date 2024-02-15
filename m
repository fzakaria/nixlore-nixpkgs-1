From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 15 Feb 2024 21:45:57 +0000
Message-ID: <286522.rc1491707397@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478595566@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478595566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1491707397
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "plasma-workspace";
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./tool-paths.patch;
> +      xmessage = "${lib.getBin xorg.xmessage}/bin/xmessage";
> +      xsetroot = "${lib.getBin xorg.xsetroot}/bin/xsetroot";
> +      qdbus = "${lib.getBin qttools}/bin/qdbus";

There is an alternative function `lib.getExe'` which takes an executable as a second parameter. So `lib.getExe' qttools "qdbus"` would be equivalent.
