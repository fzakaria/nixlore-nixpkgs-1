From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages.mopidy-ytmusic: relax client libraries versions
Date: Tue, 19 Dec 2023 13:07:32 +0000
Message-ID: <273613.c1862727869@nixpkgs.nixlore.dev>
In-Reply-To: <273613@nixpkgs.nixlore.dev>
References: <273613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273613#issuecomment-1862727869
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I tested this PR on my aarch64-linux, it did successfully become enabled, but it threw an exception while browsing my Liked Songs:
> 
> ```
> Dec 18 20:28:54 nixos mopidy[175478]: ERROR    2023-12-18 20:28:54,138 [175478:Core-13 (_actor_loop)] mopidy.core.library
> Dec 18 20:28:54 nixos mopidy[175478]:   YTMusicBackend backend caused an exception.
> Dec 18 20:28:54 nixos mopidy[175478]: Traceback (most recent call last):
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/mopidy/core/library.py", line 17, in _backend_error_handling
> Dec 18 20:28:54 nixos mopidy[175478]:     yield
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/mopidy/core/library.py", line 230, in lookup
> Dec 18 20:28:54 nixos mopidy[175478]:     result = future.get()
> Dec 18 20:28:54 nixos mopidy[175478]:              ^^^^^^^^^^^^
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/pykka/_threading.py", line 68, in get
> Dec 18 20:28:54 nixos mopidy[175478]:     raise exc_value
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/pykka/_actor.py", line 238, in _actor_loop_running
> Dec 18 20:28:54 nixos mopidy[175478]:     response = self._handle_receive(envelope.message)
> Dec 18 20:28:54 nixos mopidy[175478]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/pykka/_actor.py", line 349, in _handle_receive
> Dec 18 20:28:54 nixos mopidy[175478]:     return callee(*message.args, **message.kwargs)
> Dec 18 20:28:54 nixos mopidy[175478]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/mopidy_ytmusic/library.py", line 473, in lookup
> Dec 18 20:28:54 nixos mopidy[175478]:     return [self.getTrack(bId)]
> Dec 18 20:28:54 nixos mopidy[175478]:             ^^^^^^^^^^^^^^^^^^
> Dec 18 20:28:54 nixos mopidy[175478]:   File "/nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/mopidy_ytmusic/library.py", line 972, in getTrack
> Dec 18 20:28:54 nixos mopidy[175478]:     tv = track["videoDetails"]
> Dec 18 20:28:54 nixos mopidy[175478]:          ~~~~~^^^^^^^^^^^^^^^^
> Dec 18 20:28:54 nixos mopidy[175478]: KeyError: 'videoDetails'
> ```
> 
> It looks like it still installed the new ytmusicapi-1.3.2:
> 
> ```
> $ ls -l /nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/*ytmusic*
> lrwxrwxrwx 1 root root 119 Dec 31  1969 /nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/mopidy_ytmusic -> /nix/store/naysykzfq98kb8fgm1zlmyvfp54fj036-python3.11-mopidy-ytmusic-0.3.8/lib/python3.11/site-packages/mopidy_ytmusic
> lrwxrwxrwx 1 root root 135 Dec 31  1969 /nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/mopidy_ytmusic-0.3.8.dist-info -> /nix/store/naysykzfq98kb8fgm1zlmyvfp54fj036-python3.11-mopidy-ytmusic-0.3.8/lib/python3.11/site-packages/mopidy_ytmusic-0.3.8.dist-info
> lrwxrwxrwx 1 root root 111 Dec 31  1969 /nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/ytmusicapi -> /nix/store/snhwb22m6r4wqa94dya50azibzlr7d56-python3.11-ytmusicapi-1.3.2/lib/python3.11/site-packages/ytmusicapi
> lrwxrwxrwx 1 root root 127 Dec 31  1969 /nix/store/yr6hcgy3vx6xvskxzjrlma9gp1jszf0v-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/ytmusicapi-1.3.2.dist-info -> /nix/store/snhwb22m6r4wqa94dya50azibzlr7d56-python3.11-ytmusicapi-1.3.2/lib/python3.11/site-packages/ytmusicapi-1.3.2.dist-info
> ```

I removed the version restriction. BTW I am using it without logging in.
