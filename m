From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Sat, 17 May 2025 21:59:32 +0000
Message-ID: <404758.c2888601928@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2888601928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One challenge to this is that locale environment variables don't have a `/UTF-8` suffix, for some reason. Maybe someone more familiar can weigh in on this?

I'm not necessarily more familiar, but I think that a good behavior would be the following:

- Require the usage of the `/UTF-8` suffixes in `extraLocales` - so also the potential build error message will be consistent and sensible.
- Add the `/UTF-8` suffix to locales specified in `extraLocaleSettings` and `defaultLocale`, when computing `aggregatedLocales`.
