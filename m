From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 12:03:32 +0000
Message-ID: <333321.rc1711341113@nixpkgs.nixlore.dev>
In-Reply-To: <333321.patch.8ee98294a629@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.patch.8ee98294a629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711341113
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo_f3kdb/package.nix b/pkgs/by-name/ne/neo_f3kdb/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sed -E -i '/^find_package\(Git /,+2d' CMakeLists.txt
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/lib/vapoursynth"
> +    cp libneo-f3kdb${hostPlatform.extensions.sharedLibrary} "$out/lib/vapoursynth"

```suggestion
    install -D -t "$out/lib/vapoursynth" libneo-f3kdb${hostPlatform.extensions.sharedLibrary}
```
`install` can create the target directories and copy the file(s) in a single command. You just need to take into consideration that `install` will by default make files executable, which is appropriate for shared libraries and executables. For other files you’d have specify the mode explicitly with `-m`.

Feel free to keep it as `mkdir` + `cp` if you prefer to keep it explicit.
