From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Wed, 25 Sep 2024 07:45:55 +0000
Message-ID: <344213.c2373313695@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2373313695
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The X authorisation issues is a bit strange, `DISPLAY` shouldn't get unset by `--pure`. Maybe check it's still set and you could try adjusting your X11 authorisation with `xhost +local:` or something similar. The segfault seems to be some interaction with your OS though, at a guess due to locale since you're getting a lot of errors around that when loading R and when you load the package in positron.
