From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: fix include path
Date: Sun, 06 Apr 2025 04:33:01 +0000
Message-ID: <390573.rc2030034552@nixpkgs.nixlore.dev>
In-Reply-To: <390573.patch.3163133ce596@nixpkgs.nixlore.dev>
References: <390573@nixpkgs.nixlore.dev> <390573.patch.3163133ce596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390573#discussion_r2030034552
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -157,6 +157,10 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags =
>      [
> +      # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
> +      # (setting it to an absolute path causes include files to go to $out/$out/include,
> +      #  because the absolute path is interpreted with root at $out).

The comment is somewhat misleading, implying that the current `dev` output has headers at the wrong location, which isn't true.

Change to something like "look for the headers in $out/$out/include" instead if that's what you mean.
