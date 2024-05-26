From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proxmox-auto-install-assistant: init at 8.2.6
Date: Sun, 26 May 2024 08:23:10 +0000
Message-ID: <314740.rc1615129372@nixpkgs.nixlore.dev>
In-Reply-To: <314740.patch.bd7f07de25db@nixpkgs.nixlore.dev>
References: <314740@nixpkgs.nixlore.dev> <314740.patch.bd7f07de25db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314740#discussion_r1615129372
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ xorriso ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Proxmox Auto Install Assistant";
> +    homepage = "https://www.proxmox.com";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ alafranque ];

```suggestion
    maintainers = with maintainers; [ alafranque ];
    mainProgram = "proxmox-auto-install-assistant";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
