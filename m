From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 01:27:02 +0000
Message-ID: <392426.c2752996528@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752996528
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The failing line is not printing the exact command it's running (will fix) but the commands the test actually runs are:
>
> >python3 qr-backup --skip-checks - --backup-date 2022-09-22 --encrypt PASSWORD
> > python3 qr-backup --restore - --encrypt PASSWORD

Those both work flawlessly when run manually—~~I’m guessing a dependency must be missing from the test environment for some reason? Weird. Welp; can hopefully just binary search that.~~

Nope.
I threw in `breakpointHook`. Maybe I can `strace` this from the test env.
