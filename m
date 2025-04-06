From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picolibc: init at 1.8.9
Date: Sun, 06 Apr 2025 21:02:41 +0000
Message-ID: <395318.c2781666805@nixpkgs.nixlore.dev>
In-Reply-To: <395318@nixpkgs.nixlore.dev>
References: <395318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395318#issuecomment-2781666805
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, would be cool if picolibc could be used just like any other libc in nixpkgs (with `isNone` platforms)

> Get this hooked up so it can be used as a libc

FYI you will probably run into libc++ (or probably libstdc++ too, I only tried llvm) expecting features that picolibc cannot provide (e.g. a clock).

You might find it useful to look at my PR attempting to address this, and the discussions there: https://github.com/NixOS/nixpkgs/pull/352629

(Unfortunately I don't have the time to work on it right now, feel free to cannibalize parts of it if they are useful and you are working on a more comprehensive solution.)
