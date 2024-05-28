From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 07:07:14 +0000
Message-ID: <315257.rc1616705575@nixpkgs.nixlore.dev>
In-Reply-To: <315257.patch.f8657eb70bb9@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.patch.f8657eb70bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1616705575
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Emulator of x86-based machines forked from 86Box.";
> +    mainProgram = "PCBox";
> +    homepage = "https://pcbox-emu.xyz/";
> +    license = with licenses; [ gpl2Only ] ++ optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
> +    maintainers = [ maintainers.syboxez ];
> +    platforms = platforms.linux;

You have conditions for darwin above but limit the platforms to just linux.

Assuming you meant that darwin is currently broken something like this would be better.
```suggestion
    platforms = platforms.unix;
    broken = stdenv.isDarwin;
```
