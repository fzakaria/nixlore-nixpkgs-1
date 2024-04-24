From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: update to glfw 3.4
Date: Wed, 24 Apr 2024 00:34:39 +0000
Message-ID: <306264.c2073714551@nixpkgs.nixlore.dev>
In-Reply-To: <306264@nixpkgs.nixlore.dev>
References: <306264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306264#issuecomment-2073714551
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using this in the standard `glfw` package would also allow for us to drop the `withWaylandGLFW` override from `prismlauncher` entirely, making wayland support a default

Pros:
1. This is not a breaking change and it makes more fail cases pass. Though the implementation is kinda not ideal, it's a best effort one.
2. Makes the wayland backend usable by default, which benefits all downstream packages other than Minecraft.
3. No user overriding or recompilation is required.

Cons:
1. The author of the patch `@DanShaders` thinks the patch is too hacky. I'm not sure if it could be upstreamed or the functionality would be "correctly" implemented in the future. I'm not an expert on GLFW and/or wayland.
2. We need to maintain the patch in-tree in case of future GLFW updates, because they need to be updated together. I don't think I'm competent for it. At least we need another maintainer for the package and/or patch in nixpkgs.

Use the patch in the main package but disabled by default is another approach, but it will requires end-users to override and recompile GLFW (though, it does not take too long).
