From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Tue, 24 Sep 2024 14:57:54 +0000
Message-ID: <341078.rc1773540098@nixpkgs.nixlore.dev>
In-Reply-To: <341078.rc1773145020@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev> <341078.rc1773145020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#discussion_r1773540098
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = {
> +    description = "CLI to export Excalidraw drawings to SVG and PDF";
> +    homepage = "https://github.com/Timmmm/excalidraw_export";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ venikx ];
> +    mainProgram = "excalidraw_export";

That would work, but if Darwin builds are supported upstream, but are broken locally (at the Nixpkgs level), setting `broken` to `stdenv.isDarwin` is better.
