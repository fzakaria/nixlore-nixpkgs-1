From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sun, 17 Dec 2023 18:59:51 +0000
Message-ID: <274806.c1859251740@nixpkgs.nixlore.dev>
In-Reply-To: <274806@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#issuecomment-1859251740
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s how I feel about the version reference you asked me to keep!

Frankly I have a bit of whiplash. Either constants like this ought to be
extracted or they shouldn’t. One rule shouldn’t apply to name and another
to version.

I prefer the “duplications” patch with version and an explicitly specified
tag that I originally sent out.

On Sun, Dec 17, 2023 at 10:46 AM kirillrdy ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/by-name/qr/qrtool/package.nix
> <https://github.com/NixOS/nixpkgs/pull/274806#discussion_r1429240878>:
>
> >
>    nativeBuildInputs = [ asciidoctor installShellFiles ];
>
>    postInstall = ''
>      # Built by ./build.rs using `asciidoctor`
> -    installManPage ./target/*/release/build/qrtool*/out/*.?
> +    installManPage ./target/*/release/build/${name}*/out/*.?
>
> using pname in here and other places is an anti pattern.
>
> eg if repo gets renamed tomorrow ( eg fork ) unlikely that all other
> references will also be renamed
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/274806#pullrequestreview-1785495028>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAKWV47OG3PQIN3GOLI5ILYJ442FAVCNFSM6AAAAABAXZNAIWVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTOOBVGQ4TKMBSHA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
