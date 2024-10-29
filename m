From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrord: init at 3.125.0
Date: Tue, 29 Oct 2024 06:45:03 +0000
Message-ID: <349722.rc1820174111@nixpkgs.nixlore.dev>
In-Reply-To: <349722@nixpkgs.nixlore.dev>
References: <349722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349722#discussion_r1820174111
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirrord-bin/package.nix b/pkgs/by-name/mi/mirrord-bin/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Run local processes in the context of Kubernetes environment";
> +    homepage = "https://mirrord.dev/";
> +    license = licenses.mit;
> +    platforms = attrNames manifest.assets;
> +    maintainers = with maintainers; [ aaronjheng ];
> +    mainProgram = "mirrord";

```suggestion
    mainProgram = "mirrord";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
