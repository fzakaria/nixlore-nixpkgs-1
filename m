From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Tue, 10 Dec 2024 12:22:27 +0000
Message-ID: <363649.rc1878001786@nixpkgs.nixlore.dev>
In-Reply-To: <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1878001786
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -2,65 +2,67 @@
> [...]
> +  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
> +    mkdir -p $out/share/{applications,completions,man}
> +    cp assets/himalaya.desktop "$out"/share/applications/
> +    ${emulator} "$out"/bin/himalaya man "$out"/share/man
> +    ${emulator} "$out"/bin/himalaya completion bash > "$out"/share/completions/himalaya.bash
> +    ${emulator} "$out"/bin/himalaya completion elvish > "$out"/share/completions/himalaya.elvish
> +    ${emulator} "$out"/bin/himalaya completion fish > "$out"/share/completions/himalaya.fish
> +    ${emulator} "$out"/bin/himalaya completion powershell > "$out"/share/completions/himalaya.powershell

Good to see you cover all 5 NixOS powershell users :P
