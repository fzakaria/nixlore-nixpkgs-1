From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: introduce `mirror://`
Date: Tue, 10 Jun 2025 17:03:30 +0000
Message-ID: <414807.c2960011208@nixpkgs.nixlore.dev>
In-Reply-To: <414807@nixpkgs.nixlore.dev>
References: <414807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414807#issuecomment-2960011208
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why this change is actually necessary. Did you have problems with downloading from downloads.jetbrains.com?

Yes, it seems to be considerably less reliable on my ISP than download-cf.jetbrains.com.

> Also there is a discussion about whether we want to have that many mirrors #409110

If I understand correctly, most of the arguments listed there do not apply in this case. JetBrains packages do not seem to get cached by nix (because they are unfree?). The connections are not unencrypted, neither is any FTP involved. And the concern is not with the load on JetBrains's servers but with availability & reliability.

---

> to your side-comment: modern nixpkgs-review downloads the GitHub eval report, when you have the `gh` cli installed locally and are logged in.

Ah, thanks a lot! A bit sad that I have to open a PR before I can test this, but it's a major improvement indeed. Btw, might there be a way to cache the eval stage locally somehow? Maybe make it go through the newer `nix` commands instead of `nix-eval`, so that there's some eval-caching (if I'm not mistaken). Or just generate a report locally once and then be able to reuse for subsequent invocations of the `nixpkgs-review`?
