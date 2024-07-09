From: "minego" <minego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd
Date: Tue, 09 Jul 2024 21:07:31 +0000
Message-ID: <325836.c2218732296@nixpkgs.nixlore.dev>
In-Reply-To: <325836@nixpkgs.nixlore.dev>
References: <325836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325836#issuecomment-2218732296
X-GitHub-Login: minego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     fprintd = prev.fprintd.overrideAttrs (oldAttrs: rec {
>       version = "1.94.3";
>       src = final.fetchFromGitLab {
>         domain = "gitlab.freedesktop.org";
>         owner = "libfprint";
>         repo = "fprintd";
>         rev = "v${version}";
>         sha256 = "sha256-shH+ctQAx4fpTMWTmo3wB45ZS38Jf8RknryPabfZ6QE=";
>       };
>       patches = [];
>       mesonCheckFlags = [
>         "--no-suite" "fprintd:PAM"
>         "--no-suite" "fprintd:TestPamFprintd"
>       ];
>     });
> ```
> 
> This works with the above overlay.

Thank you! That got me past the `fprintd` failure.

Unfortunately I'm now failing on an unrelated python issue. *sigh* Seems like a big mess today...
