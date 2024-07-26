From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] brainflow: init at 5.12.1
Date: Fri, 26 Jul 2024 00:56:31 +0000
Message-ID: <328019.rc1692348225@nixpkgs.nixlore.dev>
In-Reply-To: <328019.rc1681827669@nixpkgs.nixlore.dev>
References: <328019@nixpkgs.nixlore.dev> <328019.rc1681827669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328019#discussion_r1692348225
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    (fetchpatch {
> +      # Fixes an incorrect use of an environment variable during the build
> +      url = "https://github.com/brainflow-dev/brainflow/commit/053b8c1253b686cbec49ab4adb47c9ee02d3f99a.patch";
> +      hash = "sha256-Pfhe1ZvMagfVAGZqeWn1uHXgwlTtkOm+gyWuvC5/Sro=";
> +    })
> +  ];
> +
> +  cmakeFlags = with lib; [

Hey @AndersonTorres, it seems like you're frustrated from seeing this pattern too often, but I don't think it's appropriate to use a smiley face as feedback regardless. Especially when seen by newer contributors, this just makes for an uninviting atmosphere, so I'd appreciate it if you could improve on that :slightly_smiling_face: 

In this case I'd recommend something like

> Using `with lib;` is often [not recommended](https://nix.dev/guides/best-practices#with-scopes), see also https://github.com/NixOS/nixpkgs/pull/330035. I don't think it's necessary here.
> ```suggestion
>   cmakeFlags = [
> ```

If you don't want to type this all the time, you could also (in increasing order of difficulty):
- Use [saved replies](https://docs.github.com/en/get-started/writing-on-github/working-with-saved-replies/using-saved-replies) to not have to type the same response all the time
- Make a PR to document best practices regarding `with` in Nixpkgs, which both solidifies it as a convention for others to propagate, but also allows you to link to it
- Help creating automation to enforce such conventions automatically
- Fix the underlying problem, e.g. by pushing https://github.com/NixOS/rfcs/pull/110
