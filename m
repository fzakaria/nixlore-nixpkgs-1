From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Thu, 17 Oct 2024 02:42:56 +0000
Message-ID: <349123.c2418378591@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418378591
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does removing `SystemCallFilter` from the service fix(or introduce) any errors?

Yes, adding the `@chown` fixes the error, and allows to progress to the next one from https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418341452 (removing `SystemCallFilter` would have at least the same effect).

Of course this type of lockdown can also have some benefits, but it's unfortunately always a tradeoff as opposed to a straight win of more "informed" approaches (e.g. an app `landlock` or `seccomp`'ing itself).
