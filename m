From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] home-assistant: 2024.12.5 -> 2025.1.0
Date: Fri, 03 Jan 2025 16:00:04 +0000
Message-ID: <370625.c2569461043@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625#issuecomment-2569461043
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because pylint/astroid is an expensive rebuild and a 3.13 compatible
upgrade is already in staging.

On 03.01.25 16:42, Robert Schütz wrote:
> ***@***.**** commented on this pull request.
>
> ------------------------------------------------------------------------
>
> In pkgs/development/python-modules/home-assistant-chip-wheels/
> default.nix <https://github.com/NixOS/nixpkgs/
> pull/370625#discussion_r1901912475>:
>
>> @@ -200,7 +201,7 @@ stdenv.mkDerivation rec {
>           pyelftools
>           pygments
>           pykwalify
> -        pylint
> +        (pylint.overridePythonAttrs { doCheck = pythonOlder "3.13"; })
>
> Why don't we set that in the pylint expression?
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/
> NixOS/nixpkgs/pull/370625#pullrequestreview-2529297024>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/
> AABAED4Y2Z6B7CEU4PWRYT32I2VVZAVCNFSM6AAAAABURZHBZGVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDKMRZGI4TOMBSGQ>.
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
