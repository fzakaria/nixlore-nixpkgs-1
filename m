From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 21 May 2025 19:18:19 +0000
Message-ID: <406847.rc2100998850@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2097513358@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2097513358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2100998850
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,355 @@
> [...]
> +        albums = mkOption {
> +          type = types.str;
> +          description = "The domain under which the albums frontend will be served.";
> +        };
> +
> +        photos = mkOption {
> +          type = types.str;
> +          description = "The domain under which the photos frontend will be served.";

If we really want this, I can add a `defaultDomain` option or something like that. I had this in testing but ultimately removed it again, because I didn't like having a 4th-level domain like `web.ente.mydomain.tld` for my photos app since I will use it quite often.

If I'm completely honest, I'd rather have people choose the domain they want explicitly. How about instead of adding another option, we add `example = "";` definitions to each of the domain options? Then we'd have documented what ente does without adding another option to the mix.
