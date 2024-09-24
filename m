From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.influxdb2
Date: Tue, 24 Sep 2024 23:01:49 +0000
Message-ID: <344229.c2372536498@nixpkgs.nixlore.dev>
In-Reply-To: <344229@nixpkgs.nixlore.dev>
References: <344229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344229#issuecomment-2372536498
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I have an idea how to fix the flakyness, since I encountered something similar in kanidm recently. ~~I'll make a separate PR for that.~~

Actually, you can just try to delete the whole `if ! kill -0 ...` block. I originally added this to speed up stopping in case of an early failure but found this to be the problem in kanidm too. There seems to be some kind of data race in systemd service creation where the main pid is not yet allocated (although it somehow must be known already...) while the post start script already runs. I can't explain the problem but we don't need that block so taking this out should resolve it.
