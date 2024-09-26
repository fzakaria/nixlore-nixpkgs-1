From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] postgresql: Implement automatic extension preloading
Date: Thu, 26 Sep 2024 17:11:44 +0000
Message-ID: <334365.rc1777467564@nixpkgs.nixlore.dev>
In-Reply-To: <334365.patch.7ff91d0d89bf@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev> <334365.patch.7ff91d0d89bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365#discussion_r1777467564
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -87,6 +87,8 @@ in
>    };
>  
>    passthru = {
> +    shared_preload_library = "vectors.so";

This looks odd, is this really correct? If yes, maybe add a small comment.
