From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Tue, 06 Aug 2024 10:27:08 +0000
Message-ID: <332658.rc1705297692@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1705297692
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +
> +  meta = {
> +    homepage = "https://github.com/ChurchApps/FreeShow";
> +    description = "Free and open-source, user-friendly presenter software";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ByteSudoer ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
Avoid `with` scoping as much as possible. The maintainer list is fine, as more maintainers may be added in the future. (It's still being discussed if it's fine to keep `with lib.maintainers`. For now, keep it.)
