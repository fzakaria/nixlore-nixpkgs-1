From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-pairs: init at 0.2.0
Date: Tue, 18 Mar 2025 22:53:48 +0000
Message-ID: <391102.rc2002133799@nixpkgs.nixlore.dev>
In-Reply-To: <391102.patch.42cea0791ee6@nixpkgs.nixlore.dev>
References: <391102@nixpkgs.nixlore.dev> <391102.patch.42cea0791ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391102#discussion_r2002133799
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  preInstall = ''
> +    mkdir -p target/release
> +    ln -s ${blink-pairs-lib}/lib/libblink_pairs${ext} target/release/
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "vimPlugins.blink-pairs.blink-fuzzy-lib";

```suggestion
      attrPath = "vimPlugins.blink-pairs.blink-pairs-lib";
```
