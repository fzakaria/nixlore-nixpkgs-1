From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 18:52:51 +0000
Message-ID: <415695.c2963845180@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2963845180
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some stuff I maintain I see the bot reacting under 24h

It's because r-ryantm uses repology to check whether a package has an update.

But for some packages, especially `vscode` and `google-chrome`, repology does not handle versioning well as these packages tend to release canary, beta and dev versions in addition to stable releases.

![Image](https://github.com/user-attachments/assets/7599eb7e-6942-4eef-ba0e-bf9be096af01)

as me and jnsgruk have observed, for google-chrome it gets the update right once in a blue moon.
for vscode too, it can sometimes miss two or three releases entirely.

This can be mitigated by running the update scripts every 24 hours, ensuring we are on top of the releases.

> those packages were cheap to build, unlike e.g. chromium

chromium and firefox has their respective maintainers, kudos to hexa, networkException and emily! I'd say they are maintained pretty well. This taskforce doesn't need to cover those packages.

Ultimately if we are gonna implement a taskforce, we need a solid CI for these browsers first. It's unrealistic as emily and hexa pointed out to expect a team/individual commiter to update each packages and open a PR. The job becomes much easier if r-ryantm or another bot can just open a PR and taskforce members can merge it as soon as possible.
