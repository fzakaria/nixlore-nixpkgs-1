From: "za3k" <za3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Tue, 25 Mar 2025 22:12:06 +0000
Message-ID: <392426.c2752666106@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752666106
X-GitHub-Login: za3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I've never quite understood the idea that tests should run on every machine that installs something, rather than only for developers or as a troubleshooting step. I have added [a qr-backup issue](https://github.com/za3k/qr-backup/issues/67) to have a version of tests that is expected to pass more reliably, for packagers who feel it is necessary to to do this.

[There is a guide I wrote newly as of yesterday](https://github.com/za3k/qr-backup/blob/master/tests/test.py#L20) which I believe should be printing in the output of the tests, explaining how to debug exactly this problem. If it's not, I'm confused why not. Can you paste the output of the first two sets of tests (100b zeros, default options)?

The error is that yes, the contents of the two QR codes are slightly different. This is fixed in master already (in https://github.com/za3k/qr-backup/commit/8d40ed3e88898e85561105dc755a5595b447adee)

If you would like to work around the issue in v1.1.4 (the next release will include this fix), you can switch qr-backup's shebang line to run with Python 3.10 or later -- the problem is that different Python versions give (slightly) different gzip output.

Edit: Alternatively, don't run the tests. They take something like 5 minutes to run, so I'd rather not subject everyone who installs the software to that.
