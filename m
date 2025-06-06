From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove rec when using finalAttrs
Date: Fri, 06 Jun 2025 12:38:14 +0000
Message-ID: <414239.rc2132120324@nixpkgs.nixlore.dev>
In-Reply-To: <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
References: <414239@nixpkgs.nixlore.dev> <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414239#discussion_r2132120324
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
> @@ -48,10 +48,10 @@ buildDotnetModule (finalAttrs: rec {
>  
>    postFixup =
>      ''
> -      wrapDotnetProgram $out/lib/${finalAttrs.pname}/StructuredLogViewer.Avalonia $out/bin/${meta.mainProgram}
> +      wrapDotnetProgram $out/lib/msbuild-structured-log-viewer/StructuredLogViewer.Avalonia $out/bin/msbuild-structured-log-viewer

Leaving meta.mainProgram used would be fine — it's different to pname.
