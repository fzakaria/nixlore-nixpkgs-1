From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] analyzeMFT: init at 4.0.0
Date: Thu, 01 Aug 2024 21:16:22 +0000
Message-ID: <331325.rc1700875776@nixpkgs.nixlore.dev>
In-Reply-To: <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev> <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325#discussion_r1700875776
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      analyzeMFT.py is designed to fully parse the MFT file from an NTFS filesystem
> +      and present the results as accurately as possible in multiple formats.'';
> +    homepage = "https://github.com/rowingdude/analyzeMFT";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ MikeHorn-git ];
> +    mainProgram = "analyzeMFT";
> +  };

```suggestion
  meta = {
    description = ''
      analyzeMFT.py is designed to fully parse the MFT file from an NTFS filesystem
      and present the results as accurately as possible in multiple formats.'';
    homepage = "https://github.com/rowingdude/analyzeMFT";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ MikeHorn-git ];
    mainProgram = "analyzeMFT";
  };
```

See https://github.com/NixOS/nixpkgs/issues/208242
