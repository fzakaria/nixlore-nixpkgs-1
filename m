From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Tue, 28 May 2024 11:18:09 +0000
Message-ID: <279560.rc1617045886@nixpkgs.nixlore.dev>
In-Reply-To: <279560.patch.ae94be272036@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev> <279560.patch.ae94be272036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#discussion_r1617045886
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    homepage = "https://muffon.netlify.app/";
> +    changelog = "https://github.com/staniel359/muffon/releases/tag/v${version}";
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ octodi ];
> +    mainProgram = "muffon";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "x86_64-linux" ];
> +  };

Avoid using `with lib;` as the version reference will escape the with binding.
Further, just `agpl3` isn't a thing anymore, either agpl3Only or agpl3Plus, muffon looks like agpl3Only to me.
```suggestion
  meta = {
    description = "Advanced multi-source music streaming client";
    homepage = "https://muffon.netlify.app/";
    changelog = "https://github.com/staniel359/muffon/releases/tag/v${version}";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ octodi ];
    mainProgram = "muffon";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
  };
```
