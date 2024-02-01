From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Thu, 01 Feb 2024 09:47:12 +0000
Message-ID: <283175.rc1474136674@nixpkgs.nixlore.dev>
In-Reply-To: <283175@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#discussion_r1474136674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/libxml212.patch b/pkgs/development/interpreters/php/libxml212.patch
> @@ -0,0 +1,55 @@
> [...]
> ++	const xmlError *error = xmlGetLastError();
> + 
> + 	if (error) {
> + 		object_init_ex(return_value, libxmlerror_class_entry);
> +diff --git a/ext/soap/php_sdl.c b/ext/soap/php_sdl.c
> +index 651eab23b7..7a7ce304d6 100644
> +--- a/ext/soap/php_sdl.c
> ++++ b/ext/soap/php_sdl.c

Would not this patch need to be applied to soap in `php-packages.nix` as well? So that `php81.extensions.soap` builds?
