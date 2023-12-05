From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kea logging fails due to ignored environment variable in systemd service and inability to find lockfile.
Date: Tue, 05 Dec 2023 18:51:31 +0000
Message-ID: <265826.c1841424019@nixpkgs.nixlore.dev>
In-Reply-To: <265826@nixpkgs.nixlore.dev>
References: <265826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265826#issuecomment-1841424019
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that changing the StateDirectory to be different for each service is the proper fix. What worked for me is changing the RuntimeDirectory to be "kea" for all the Kea services. I also set RuntimeDirectoryPreserve=true so that systemd doesn't delete the runtime directory if only one service restarts.
