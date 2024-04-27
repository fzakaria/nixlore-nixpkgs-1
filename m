From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong date in `crystal --version`
Date: Sat, 27 Apr 2024 01:50:13 +0000
Message-ID: <306765.c2080313082@nixpkgs.nixlore.dev>
In-Reply-To: <306765@nixpkgs.nixlore.dev>
References: <306765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306765#issuecomment-2080313082
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apprently this configuration is incorrect and points to 1980-01-01.
> If no date information is available, it should be omitted (i.e. `SOURCE_DATE_EPOCH` should be unset or empty).

This is intentional. `SOURCE_DATE_EPOCH` is set to `315532800` by default in order to facilitate reproducible builds. Not setting it causes some build systems to use the current date at build time instead which is obviously not reproducible.

If you want a different date, you can declare `SOURCE_DATE_EPOCH` to be any epoch you want. This would however be yet another manual step in the update process. Given that this is merely an extremely minor cosmetic issue, that is not a good trade-off to make.

Other hacky solutions I've seen (and I think even done myself) is to keep the .git dir in fetchGit, record the latest commit's date into a file and then remove .git. That also has issues though.

If you could automate updating `SOURCE_DATE_EPOCH` with the src, it might be acceptable to have a `SOURCE_DATE_EPOCH` that corresponds with the upstream release date but until then, I'll close this as WONTFIX.
