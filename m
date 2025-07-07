From: "miampf" <miampf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanri: init at 0.8.1
Date: Mon, 07 Jul 2025 10:53:50 +0000
Message-ID: <422496.rc2189707308@nixpkgs.nixlore.dev>
In-Reply-To: <422496.rc2189025192@nixpkgs.nixlore.dev>
References: <422496@nixpkgs.nixlore.dev> <422496.rc2189025192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422496#discussion_r2189707308
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  preBuild = ''
> +    yarn --offline generate
> +  '';
> +
> +  meta = {
> +    description = "Modern, minimalist Kanban board that works offline";
> +    homepage = "https://www.kanriapp.com/";
> +    license = lib.licenses.gpl3;

Hmm I actually had a look at the license and copyright notice again and stumbled upon this:
> Copyright (c) 2022-2025 trobonox ([trobo@kanriapp.com](mailto:trobo@kanriapp.com)). Licensed under GPL v3 (with some files under Apache 2.0 or other licenses stated in the files themselves). The Kanri logo, name and other branding are NOT open source, full copyright belongs to trobonox.

With this, I am a bit unsure how to represent that, maybe it should even be marked as unfree since it contains unfree parts (e.g. the logo)?
