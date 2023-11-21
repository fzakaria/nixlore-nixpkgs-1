From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero_7: init at 7.0.0-beta
Date: Tue, 21 Nov 2023 18:36:45 +0000
Message-ID: <268612.c1821453947@nixpkgs.nixlore.dev>
In-Reply-To: <268612@nixpkgs.nixlore.dev>
References: <268612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268612#issuecomment-1821453947
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heyy, thx for taking the time to review!

I think it is enough not to install the update script. I oppened zotero and
tried to search for updates and it simply said that there isnt new updates.
I know this isnt enough to make an absolute conclusion, but I think is
enough to know that the program will function properly without the update
script.

I will be squashing the commits now.

On Tue, Nov 21, 2023, 09:49 stega ***@***.***> wrote:

> Hey, thanks for putting in the work! 💖 It is nice to have Zotero 7 beta
> available to circumvent CVE-2023-5217
> <https://github.com/advisories/GHSA-qqvq-6xgj-jw8g>.
>
> I could replicate that zotero_7 works on x86_64-linux, with the error
> messages you mentioned.
>
> I see you removed the postPatch (sed -i '/pref("app.update.enabled",
> true);/c\pref("app.update.enabled", false);' defaults/preferences/prefs.js),
> as the file no longer exists. However, Zotero 7 still comes with an updater
> binary — do we need to disable the auto-updating mechanism here, or is it
> enough to not manually install the updater?
>
> I'm not an active nixpkgs contributor, but maybe it's OK to leave the
> derivations in two separate files, it's the same for the Julia compiler
> <https://github.com/NixOS/nixpkgs/blob/e4ad989506ec7d71f7302cc3067abd82730a4beb/pkgs/development/compilers/julia/1.8.nix#L80>.
> I guess the commits should be merged into one before merging though.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/268612#issuecomment-1821292079>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AHBHMNIE7AMHIR2J6337FVLYFTLP7AVCNFSM6AAAAAA7SD5EKSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTQMRRGI4TEMBXHE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
