From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm_sensors: fix build, split outputs, modernize and remove perl from library closure
Date: Tue, 21 Jan 2025 19:35:26 +0000
Message-ID: <373242.rc1924269121@nixpkgs.nixlore.dev>
In-Reply-To: <373242.rc1924256548@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev> <373242.rc1924256548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242#discussion_r1924269121
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -2,41 +2,63 @@
> [...]
>    sensord ? false,
> -  rrdtool ? null,
>  }:
>  
> -assert sensord -> rrdtool != null;
> +let
> +  version = "3.6.0";
> +  tag = lib.replaceStrings [ "." ] [ "-" ] version;

Thanks for the catch! Filed #375622
