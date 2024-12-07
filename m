From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] datadog-agent: 7.50.3 -> 7.56.2
Date: Sat, 07 Dec 2024 16:17:35 +0000
Message-ID: <358927.rc1874516772@nixpkgs.nixlore.dev>
In-Reply-To: <358927.patch.b6788a461272@nixpkgs.nixlore.dev>
References: <358927@nixpkgs.nixlore.dev> <358927.patch.b6788a461272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358927#discussion_r1874516772
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
> @@ -33,7 +33,7 @@
>  #
>  # [1]: https://github.com/DataDog/integrations-core
>  
> -{ pkgs, python, extraIntegrations ? {} }:
> +{ pkgs, python, extraIntegrations ? { }, }:

Why are we passing `pkgs` here? We should import lib, fetchFromGitHub and others as needed. Current implementation makes it less overridable.
