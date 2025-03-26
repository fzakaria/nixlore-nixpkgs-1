From: "za3k" <za3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 00:32:18 +0000
Message-ID: <392426.c2752834257@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752834257
X-GitHub-Login: za3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    #ghostscript # FIXME - listed upstream but don't know what needs it yet

ghostscript is needed by 'convert' and 'zbarimg' to read PDFs.
In turn, that's needed by qr-backup for restore, or for backups with --no-skip-checks (the default)

The failing line is not printing the exact command it's running (will fix) but the commands the test actually runs are:

> python3 qr-backup --skip-checks - --backup-date 2022-09-22 --encrypt PASSWORD
> python3 qr-backup --restore - --encrypt PASSWORD

You'll want to replace the bare `-` in each with an actual file for testing.
