From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Mon, 06 May 2024 12:45:58 +0000
Message-ID: <309130.rc1590966455@nixpkgs.nixlore.dev>
In-Reply-To: <309130.r2040703275@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.r2040703275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1590966455
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.raise3d.com/ideamaker/";
> +    description = "Raise3D's 3D slicer software";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ cjshearer ];

```suggestion
  meta = {
    homepage = "https://www.raise3d.com/ideamaker/";
    description = "Raise3D's 3D slicer software";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ cjshearer ];
```
