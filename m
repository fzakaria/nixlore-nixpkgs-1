From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 23 Jul 2024 06:28:26 +0000
Message-ID: <322970.c2244352747@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2244352747
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After downgrading, screen-sharing works but it fails to stop 😭 It seems the Zoom app upgrade left some garbage state behind that's affecting the downgraded app as well.

This is the error I get when I click on "stop sharing":

```
*** pw_stream_set_active called from wrong context, check thread and locking: Operation not permitted
*** impl_ext_end_proxy called from wrong context, check thread and locking: Operation not permitted
'this->recurse > 0' failed at ../src/pipewire/thread-loop.c:62 do_unlock()
```

According to [this forum comment](https://community.zoom.com/t5/Zoom-Meetings/share-screen-linux-wayland-broken/m-p/185761/highlight/true#M104400), it's an incompatibility with Pipewire 1.2.0 🤦🏽 

Awaiting the release of 6.1.5 they promised to see if it solves anything, but until then I guess I'll have to install Chromium to share my screen, as it doesn't work on Firefox either... 

---

EDIT: After downgrading Zoom to `v6.0.2.4680` and Pipewire to `v1.0.7`, things are back to normal. However, I still see a Pipewire thread loop error being logged, though it's a different one and doesn't freeze the app at least:

```
*** pw_stream_set_active called from wrong context, check thread and locking: Operation not permitted
*** impl_ext_end_proxy called from wrong context, check thread and locking: Operation not permitted
'loop->recurse > 0' failed at ../src/pipewire/thread-loop.c:426 pw_thread_loop_wait()
```
