From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: init at 3.5.13
Date: Wed, 03 Jul 2024 20:19:09 +0000
Message-ID: <320832.rc1664733622@nixpkgs.nixlore.dev>
In-Reply-To: <320832.rc1664730967@nixpkgs.nixlore.dev>
References: <320832@nixpkgs.nixlore.dev> <320832.rc1664730967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320832#discussion_r1664733622
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "Lightweight and easy-to-use repository management software dedicated for the Maven based artifacts in the JVM ecosystem";
> +    homepage = "https://github.com/dzikoysk/reposilite";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jamalam ];
> +    inherit (jre_headless.meta) platforms;
> +    mainProgram = "reposilite";
> +  };

```suggestion
  meta = {
    description = "Lightweight and easy-to-use repository management software dedicated for the Maven based artifacts in the JVM ecosystem";
    homepage = "https://github.com/dzikoysk/reposilite";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ jamalam ];
    inherit (jre_headless.meta) platforms;
    mainProgram = "reposilite";
  };
```
