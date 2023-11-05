From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-03
Date: Sun, 05 Nov 2023 05:29:09 +0000
Message-ID: <265396.c1793642711@nixpkgs.nixlore.dev>
In-Reply-To: <265396@nixpkgs.nixlore.dev>
References: <265396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265396#issuecomment-1793642711
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm might be a concurrency bug.
I am only getting this on one particular machine:

```
> deltachat-desktop@1.40.4 build:frontend:static
> node ./bin/copy.js ./static ./html-dist

node:internal/process/promises:288
            triggerUncaughtException(err, true /* fromPromise */);
            ^

[Error: ENOENT: no such file or directory, copyfile 'static/electron_html_email_view/electron_html_email_view.css' -> 'html-dist/electron_html_email_view/electron_html_email_view.css'] {
  errno: -2,
  code: 'ENOENT',
  syscall: 'copyfile',
  path: 'static/electron_html_email_view/electron_html_email_view.css',
  dest: 'html-dist/electron_html_email_view/electron_html_email_view.css'
}

Node.js v18.18.2
```
