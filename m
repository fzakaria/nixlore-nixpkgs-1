From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Thu, 07 Nov 2024 09:44:54 +0000
Message-ID: <353121.rc1832369104@nixpkgs.nixlore.dev>
In-Reply-To: <353121.patch.fd8506f99748@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev> <353121.patch.fd8506f99748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#discussion_r1832369104
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Post exploitation tool to identify and attack SCCM related assets in an Active Directory domain";
> +    homepage = "https://github.com/garrettfoster13/sccmhunter";
> +    license = licenses.mit;
> +    mainProgram = "sccmhunter.py";
> +    maintainers = with maintainers; [ purpole ];
> +  };

```suggestion
  meta = {
    description = "Post exploitation tool to identify and attack SCCM related assets in an Active Directory domain";
    homepage = "https://github.com/garrettfoster13/sccmhunter";
    changelog = "https://github.com/garrettfoster13/sccmhunter/blob/${src.rev}/changelog.md";
    license = lib.licenses.mit;
    mainProgram = "sccmhunter.py";
    maintainers = with lib.maintainers; [ purpole ];
  };
```

Please avoid `with lib` here. It may cause a confusion. refer: https://github.com/NixOS/nixpkgs/issues/208242
