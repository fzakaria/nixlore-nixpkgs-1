From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beyond-all-reason: init at 1.2988.0
Date: Thu, 31 Oct 2024 09:35:55 +0000
Message-ID: <296531.rc1824151352@nixpkgs.nixlore.dev>
In-Reply-To: <296531.patch.27be3069ae32@nixpkgs.nixlore.dev>
References: <296531@nixpkgs.nixlore.dev> <296531.patch.27be3069ae32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296531#discussion_r1824151352
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +      cp -r ${appimageContents}/usr/share/icons $out/share
> +    '';
> +  extraPkgs = pkgs: [ openal ];
> +  meta = with lib; {
> +    description = "Open source RTS game built on top of the Spring RTS Engine";
> +    homepage = "https://github.com/beyond-all-reason/beyond-all-reason";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ tgunnoe ];

```suggestion
  meta = {
    description = "Open source RTS game built on top of the Spring RTS Engine";
    homepage = "https://github.com/beyond-all-reason/beyond-all-reason";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ tgunnoe ];
```
