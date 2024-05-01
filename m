From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.videoclip: init at 0-unstable-2024-03-08
Date: Wed, 01 May 2024 10:48:57 +0000
Message-ID: <269272.rc1586167335@nixpkgs.nixlore.dev>
In-Reply-To: <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
References: <269272@nixpkgs.nixlore.dev> <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269272#discussion_r1586167335
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --replace xclip ${lib.getExe xclip} \
> +      --replace wl-copy ${lib.getExe' wl-clipboard "wl-copy"}
> +    '';
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    ${substitute}

why the extra indirection, rather than write the `substituteInPlace` invocations directly in there?
Plus, this seems to be the only self-reference in the drv, so you could drop the attrset's `rec`
