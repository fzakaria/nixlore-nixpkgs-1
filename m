From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong date in `crystal --version`
Date: Sat, 27 Apr 2024 09:55:24 +0000
Message-ID: <306765.c2080436665@nixpkgs.nixlore.dev>
In-Reply-To: <306765@nixpkgs.nixlore.dev>
References: <306765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306765#issuecomment-2080436665
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the need for a default configuration.

However it seems odd to have a nonsensical date when it can easily be prevented. If `SOURCE_DATE_EPOCH` is unset while building the Crystal package, no date will be shown. So this looks like an easy improvement.

It sounds like a reasonable idea to put the `SOURCE_DATE_EPOCH` value into the source release. I'll look into that.
Is there any established mechanism for that? I'd probably put it in a file called `src/SOURCE_DATE_EPOCH`, right next to `src/VERSION`.
