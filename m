From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyboard-layout-editor: init at 0-unstable-2019-05-14
Date: Sun, 15 Dec 2024 13:44:27 +0000
Message-ID: <353165.rc1885710107@nixpkgs.nixlore.dev>
In-Reply-To: <353165.rc1885703417@nixpkgs.nixlore.dev>
References: <353165@nixpkgs.nixlore.dev> <353165.rc1885703417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353165#discussion_r1885710107
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyboard-layout-editor/package.nix b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = {
> +    description = "Keyboard layout editor for XKB";
> +    homepage = "https://github.com/vgresak/keyboard-layout-editor";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ fliegendewurst ];
> +    mainProgram = "keyboard-layout-editor";
> +    platforms = jdk.meta.platforms;

Yeah, I asked about this on the JVM Matrix. The problem is that the resolved dependencies depend on the platform. So I'd have to combine all the deps.json. Another suggestion was to somehow use nixpkgs' openjfx package.
