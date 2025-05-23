From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.s2: fix build
Date: Fri, 23 May 2025 14:31:57 +0000
Message-ID: <410080.rc2104726515@nixpkgs.nixlore.dev>
In-Reply-To: <410080.rc2104561943@nixpkgs.nixlore.dev>
References: <410080@nixpkgs.nixlore.dev> <410080.rc2104561943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410080#discussion_r2104726515
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1190,7 +1190,10 @@ let
>      tfevents = [ pkgs.protobuf ];
>      rsvg = [ pkgs.librsvg.dev ];
>      ssh = with pkgs; [ libssh ];
> -    s2 = [ pkgs.openssl.dev ];
> +    s2 = with pkgs; [
> +      abseil-cpp_202407

I think let's not pin it as it makes it harder to remove old versions of abseil-cpp in nixpkgs. We can pin it later if it turns out to be problematic.
