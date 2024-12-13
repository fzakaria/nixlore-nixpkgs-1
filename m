From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binary-object-scanner: init at 3.3.1
Date: Fri, 13 Dec 2024 02:57:19 +0000
Message-ID: <363844.rc1883179622@nixpkgs.nixlore.dev>
In-Reply-To: <363844.patch.18f688a8dd6a@nixpkgs.nixlore.dev>
References: <363844@nixpkgs.nixlore.dev> <363844.patch.18f688a8dd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363844#discussion_r1883179622
X-GitHub-Login: Aleksanaa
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

```suggestion
  meta = {
    homepage = "https://github.com/SabreTools/BinaryObjectScanner";
    description = "C# protection, packer, and archive scanning library. Provides ProtectionScan and ExtractionTool.";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ hughobrien ];
    platforms = lib.platforms.unix ++ lib.platforms.windows;
    mainProgram = "ProtectionScan";
  };
```
