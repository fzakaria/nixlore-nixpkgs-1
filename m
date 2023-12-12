From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Tue, 12 Dec 2023 08:43:30 +0000
Message-ID: <273438.rc1423647958@nixpkgs.nixlore.dev>
In-Reply-To: <273438.rc1422450315@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.rc1422450315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1423647958
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,16 +2,36 @@
> [...]
> +    "-X main.version=v${version}"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"
> +    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
> +  '';

Thank you for your feedback and caring for this package, @doronbehar.
Yes, the commit and date can be inferred from the version. Unfortunately pdfcpu has seen a [force push recently](https://github.com/pdfcpu/pdfcpu/issues/751#issuecomment-1849038946), yet I think that does not necessarily justify the overhead of a Git clone.

As for the date ldflag, what are your thoughts on taking a similar approach to the [teller package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/teller/default.nix), which defines date manually. The pdfcpu package could to the same with commit and date and these would then need to be updated along with the version and hash in future updates?

If you think this is an acceptable approach I'll happily update this PR accordingly. Otherwise I'll gladly follow the proposal from your previous comment with the notion to not add `(Nix)` as this seems to be uncommon and use `1970-01-01T00:00:00Z` as the date as this uses the same date format as pdfcpu if VCS information is available during the build.

 ℹ️ Commonly used `main.date` values in other Go packages available in nixpkgs
```sh
% nix run nixpkgs#silver-searcher -- -G default.nix --no-filename 'main\.date' | sed '/^$/d'
      "-X main.date=1970-01-01-00:00:01"
    "-X main.date=nix-byrev"
    "-X main.date=1970-01-01T00:00:00Z"
  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}" "-X main.date=unknown" ];
    "-X main.date=unknown"
    "-X" "main.date=${srcInfo.date}"
    "-X=main.date=1970-01-01"
    "-X main.date=unknown"
    "-X main.date=${date}"
    "-X main.date=19700101-00:00:00"
    "-s" "-w" "-X main.version=${version}" "-X main.commitHash=${src.rev}" "-X main.date=19700101T000000"
  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}" "-X main.date=unknown" ];
  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}" "-X main.date=unknown" ];
    "-X main.date=1970-01-01-00:00:01"
    "-X main.date=1970-01-01-00:00:01"
    "-X main.date=19700101T000000Z"
```
