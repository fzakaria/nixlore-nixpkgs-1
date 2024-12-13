From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binary-object-scanner: init at 3.3.1
Date: Fri, 13 Dec 2024 14:52:17 +0000
Message-ID: <363844.rc1884053441@nixpkgs.nixlore.dev>
In-Reply-To: <363844.rc1883179622@nixpkgs.nixlore.dev>
References: <363844@nixpkgs.nixlore.dev> <363844.rc1883179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363844#discussion_r1884053441
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary-object-scanner/package.nix b/pkgs/by-name/bi/binary-object-scanner/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/SabreTools/BinaryObjectScanner";
> +    description = "C# protection, packer, and archive scanning library. Provides ProtectionScan and ExtractionTool.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hughobrien ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "ProtectionScan";
> +  };

If you just want this to support all the platforms that the dotnet-sdk/runtime supports, you can just leave it blank and `buildDotnetModule` will fill it in.  It's going to intersect it with the sdk platforms anyway.
