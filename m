From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-media: remove msrestazure dependency
Date: Fri, 06 Dec 2024 06:35:47 +0000
Message-ID: <362148.rc1872672536@nixpkgs.nixlore.dev>
In-Reply-To: <362148.rc1871961194@nixpkgs.nixlore.dev>
References: <362148@nixpkgs.nixlore.dev> <362148.rc1871961194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362148#discussion_r1872672536
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-media/default.nix b/pkgs/development/python-modules/azure-mgmt-media/default.nix
> @@ -2,29 +2,27 @@
> [...]
> -  propagatedBuildInputs = [
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
>      msrest
> -    msrestazure
>      azure-common
>      azure-mgmt-core

Lots of them have that: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+disabled+%3D+pythonOlder+%223.9%22%3B+azure&type=code

I think it would be good to do so if we know why we're doing it (don't do it based on superstition).
