From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_4_3: drop
Date: Sat, 12 Dec 2026 01:16:13 +0000
Message-ID: <598416.c7641025662@nixpkgs.nixlore.dev>
In-Reply-To: <598416@nixpkgs.nixlore.dev>
References: <598416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598416#issuecomment-7641025662
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite the quote i'm looking for but:

> The pre-release cleanup consists of multiple small cleanups to keep the release secure throughout its lifecycle while also maintaining some level of cleanliness.
> - Remove attributes that we know we will not be able to support, especially if there is a stable alternative ...

Source: https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html#pre-release-cleanup

Yes, we do drop stuff that isn't supported through the entire lifecycle. I also don't see why we should continue to ship the old version. You can have multiple versioned packages and an support window overlap to enable a smooth transition while also dropping it once that is done (if that seems necessary). And admittedly that window might be quite short given when libressl updates seem to happen and when we do our release. But i'm just saying i think there is no requirement not to do that and still drop it in time for the release.

> Actually, should this PR just target 26.11 then, if we care about not having a package there that will reach its EOL a month before 26.11 itself does

One month without support is most certainly a problem. Especially for a crypto package.

We usually don't drop stuff from stable. That is somewhat the point of stable (There are exceptions. For example browsers drops are usually propagated due to the high risk nature.).
Users of the stable branch should be able to plan for stuff staying available for the duration of a release.
If unexpected problems arise we mark them as vulnerable. That means they are no longer build by hydra but users can still choose to use them if they need them for some reason. But there shouldn't be, in general, expected EoL dates during an release. (ofc, as always, there are exceptions, for example if an software doesn't even have an version which is supported for 7 months)
