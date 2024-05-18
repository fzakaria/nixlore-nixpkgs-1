From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28 notify_push requires restart
Date: Sat, 18 May 2024 22:59:05 +0000
Message-ID: <312633.c2119023443@nixpkgs.nixlore.dev>
In-Reply-To: <312633@nixpkgs.nixlore.dev>
References: <312633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312633#issuecomment-2119023443
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this is a good idea since existing Unix sockets are [removed](https://github.com/nextcloud/notify_push/blob/d0fa194c2900c3f3e1f9a507c23977bd98e82ae9/src/lib.rs#L387) on server startup (and shutdown), possibly interfering with the socket management of SystemD.
I don't know why the connection succeeds after restart or when the socket provided by SystemD is replaced by another socket by notify_push, but I think a more robust way to implement this is to set `Type=notify` which would delay the execution of `ExecStartPost` until the server signals that it is ready.
However something like this would require support by upstream, I could work on a pull request.

Edit: After doing some testing it seems that for notifying SystemD to work notify_push has to be the main process of the service, which can be arranged easily by using `exec` in the start script.
