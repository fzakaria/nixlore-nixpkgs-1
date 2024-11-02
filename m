From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsltng: init at 2.5.0
Date: Sat, 02 Nov 2024 16:57:21 +0000
Message-ID: <352804.c2453047629@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804#issuecomment-2453047629
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What failures are you seeing related to `saxonche`? I just removed it from my system and it still builds for me. It appears only to be used in `linkcheck.py` which (I think) is allowed to fail during the build.

I just checked the test suite. It did skip `linkcheck` for inability to import modules. However, when running the task `:a11y.xspec`, Gradle failed to run `/build/source/build/xspec-2.2.4/bin/xspec.sh`, which of course did not exist. I know nothing about how Gradle works, and can't find anything in `build.gradle` referring to that absolute path.

Is that related to
https://github.com/docbook/xslTNG/blob/5e956019b2395af1779fa8bffb9923ee59b4ec53/build.gradle#L1790
?
