From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck-cli: fix missing `java.logging` module
Date: Sat, 19 Jul 2025 21:10:44 +0000
Message-ID: <423987.c3092574016@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987#issuecomment-3092574016
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After playing around with `java --list-modules` I found that the temurin JRE almost has every module that the original JDK has except those that are almost certainly not used during runtime.

I copied the list of modules that the temurin JRE used a put them into the module list for our minimal (well, not that minimal anymore) openjdk-based JRE and found that it takes up around the same space (136M) as the temurin JRE (125M).

I don't know if this was relevant at all, but I guess I still wanted to share my findings.

---

If you want to avoid any issues with the package, you could just revert back to using the full jdk and let consumers `.override` that if they want to risk chopping off some modules.

I do *not* use java in production or anywhere, really, so take anything I say with a grain of salt.
