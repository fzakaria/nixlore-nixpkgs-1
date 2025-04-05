From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:07:21 +0000
Message-ID: <396271.rc2029830732@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029830732
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    description = "Download manager supporting many protocols";
> +    homepage = "https://www.freedownloadmanager.org";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ maintainers.scriptod ];
> +    mainProgram = "fdm";
> +  };

Quick formatting nitpick:
```suggestion
  meta = {
    description = "Download manager supporting many protocols";
    homepage = "https://www.freedownloadmanager.org";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    maintainers = with lib.maintainers; [ scriptod911 ];
    mainProgram = "freedownloadmanager";
  };
```
