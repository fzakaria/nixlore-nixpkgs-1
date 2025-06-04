From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Wed, 04 Jun 2025 01:49:29 +0000
Message-ID: <413480.c2938031680@nixpkgs.nixlore.dev>
In-Reply-To: <413480@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#issuecomment-2938031680
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting behavior! Even with `versionCheckDontIgnoreEnvironment` or by setting `XDG_CONFIG_HOME` or `BORING_CONFIG`, it still raises an error:

>panic: Home directory not found: $HOME is not defined

https://github.com/alebeck/boring/blob/b98c1b492cb2ad1cf90449eaaffdbce0d1054a89/internal/paths/paths.go#L11-L14
https://github.com/alebeck/boring/blob/b98c1b492cb2ad1cf90449eaaffdbce0d1054a89/internal/config/config.go#L35-L53

I don't think this will pass even if we use `versionCheckKeepEnvironment(still in staging)`. So, I agree to use `testers.testVersion` for this package. :+1:
Thanks for your consideration. 🙏
