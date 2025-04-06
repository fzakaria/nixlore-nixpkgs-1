From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textcompare: init at 0.1.2
Date: Sun, 06 Apr 2025 04:23:57 +0000
Message-ID: <396190.rc2030032955@nixpkgs.nixlore.dev>
In-Reply-To: <396190.patch.071b19310e86@nixpkgs.nixlore.dev>
References: <396190@nixpkgs.nixlore.dev> <396190.patch.071b19310e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396190#discussion_r2030032955
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textcompare/package.nix b/pkgs/by-name/te/textcompare/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Simple desktop app to compare old and new text";
> +    homepage = "https://github.com/josephmawa/TextCompare";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ iamanaws ];
> +    mainProgram = "io.github.josephmawa.TextCompare";

We might have to see what others think, but I think that publishing this where the binary produced is named `io.github.josephmawa.TextCompare` feels wild. I'm not a flatpak person, but surely that name just comes from trying to scope names based on source, right? Doing a mv in postInstall step to name it like `TextCompare` feels like it would make a lot more sense here.

I'm happy to remove this request changes if you disagree.
