From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal
Date: Thu, 19 Dec 2024 06:00:46 +0000
Message-ID: <366421.c2552856170@nixpkgs.nixlore.dev>
In-Reply-To: <366421@nixpkgs.nixlore.dev>
References: <366421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366421#issuecomment-2552856170
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And there I thought, since I managed to reproduce it locally twice, it wouldn't be a flakey test, and now after a few hundred runs of the test, it doesn't fail once.

Given that the upstream code *shouldn't* have the issue that I thought it would (it all traces to Python 3.12 `socket` which defaults to `AF_INET` anyway, and once more I've mixed up *ECONNRESET* and *ECONNREFUSED*), this seems to be another flakey test as per #327323.
