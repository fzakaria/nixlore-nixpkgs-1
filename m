From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-04-03 -> 0-nightly-2025-04-13
Date: Sun, 13 Apr 2025 13:50:48 +0000
Message-ID: <398290.r2762764998@nixpkgs.nixlore.dev>
In-Reply-To: <398290@nixpkgs.nixlore.dev>
References: <398290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398290#pullrequestreview-2762764998
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```shell
thread 'main' panicked at core/src/display_object/movie_clip.rs:2493:28:
already borrowed: BorrowMutError
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
2025-04-13T13:44:16.078581Z ERROR rfd::backend::xdg_desktop_portal: Failed to open zenity dialog: No such file or directory (os error 2)    
Aborted (core dumped)
```

```shell
thread 'main' panicked at core/src/display_object/movie_clip.rs:2493:28:
already borrowed: BorrowMutError
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted (core dumped)
```

I keep getting these errors when running certain flash programs. Looks like a wide-affecting regression[1] when looking at the ruffle issue tracker.

Lets hold off on this release till it's resolved. 

[1]: https://github.com/ruffle-rs/ruffle/issues?q=is%3Aissue%20state%3Aopen%20BorrowMutError%20

@jchv How's building on Darwin,  is there any follow-up from the previous PR?
