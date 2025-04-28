From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:40:44 +0000
Message-ID: <402086.c2835115616@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835115616
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be `JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";`? That failing test `'eval file with non-ASCII name'` was introduced after that tests patch came around. In the [upstream PR](https://github.com/apple/pkl/pull/696) they also found out this test is a bit flaky. [Their CI](https://app.circleci.com/pipelines/github/apple/pkl/1384/workflows/ed784a9c-a0c9-4d44-8a9b-cfd23fe6488a/jobs/7780) even failed. They then merged [a PR which excludes the test](https://github.com/apple/pkl/pull/737) but only for the native build. They don't test jpkl in CI, so I guess we are the first to encounter it...
