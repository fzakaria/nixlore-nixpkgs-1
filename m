From: "venikx" <venikx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Tue, 24 Sep 2024 15:16:44 +0000
Message-ID: <341078.rc1773573279@nixpkgs.nixlore.dev>
In-Reply-To: <341078.rc1773145020@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev> <341078.rc1773145020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#discussion_r1773573279
X-GitHub-Login: venikx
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

> That would work, but if Darwin builds are supported upstream, but are broken locally (at the Nixpkgs level), setting `broken` to `stdenv.isDarwin` is better.

I am not sure if I fully understand this. With upstream, do you mean the original library, so in this case https://github.com/Timmmm/excalidraw_export? If yes, from what I understand, macOS should be supported by it, but I think it needs to be built differently (the canvas internal deps, requires some binaries to exist in the environment, and I added them for linux, but not sure for darwin).

The last thing you mentioned, would look like this?
```suggestion
    mainProgram = "excalidraw_export";
    broken = stdenv.isDarwin; 
```
