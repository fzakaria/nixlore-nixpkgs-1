From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 6.0.0 -> 7.0.1
Date: Fri, 25 Oct 2024 16:27:23 +0000
Message-ID: <350989.c2438264764@nixpkgs.nixlore.dev>
In-Reply-To: <350989@nixpkgs.nixlore.dev>
References: <350989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350989#issuecomment-2438264764
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made good progress but now running into this:
```
┏━ 1 Errors: 
 ⋮ 
┃        >    Compiling urlencoding v2.1.3
┃        >    Compiling librqbit-tracker-comms v2.0.0 (/build/source/crates/tracker_comms)
┃        >    Compiling tempfile v3.12.0
┃        >    Compiling tar v0.4.41
┃        >    Compiling librqbit-upnp-serve v0.1.0 (/build/source/crates/upnp-serve)
┃        >    Compiling tracing-subscriber v0.3.18
┃        > error: failed to run custom build command for `librqbit v7.0.1 (/build/source/crates/librqbit)`
┃        >
┃        > Caused by:
┃        >   process didn't exit successfully: `/build/source/desktop/src-tauri/target/release/build/librqbit-9a6dc49cc61f7e3c/build-script-build` (exit status: 101)
┃        >   --- stdout
┃        >   cargo:rerun-if-changed=webui/src
┃        >
┃        >   --- stderr
┃        >   thread 'main' panicked at /build/source/crates/librqbit/build.rs:52:37:
┃        >   called `Result::unwrap()` on an `Err` value: "npm install" failed
┃        >
┃        >   stderr: sh: line 1: npm: command not found
┃        >
┃        >
┃        >   stdout:
┃        >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        > warning: build failed, waiting for other jobs to finish...
┃        >     Error failed to build app: failed to build app
```
It tries to build the node dependency that we already built beforehand, which is incredibly unhelpful (in our case that is).
