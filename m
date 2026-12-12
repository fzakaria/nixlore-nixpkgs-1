From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: wake on the notify thread when a container is ready
Date: Sat, 12 Dec 2026 13:01:34 +0000
Message-ID: <591013.rc4898599342@nixpkgs.nixlore.dev>
In-Reply-To: <591013.patch.40327c1fcfa9@nixpkgs.nixlore.dev>
References: <591013@nixpkgs.nixlore.dev> <591013.patch.40327c1fcfa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591013#discussion_r4898599342
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -2011,6 +2011,7 @@ def _drain_notify_socket(self) -> None:
>                          self._notify_ready = True
>                      if leader_pid is not None:
>                          self._notify_leader_pid = leader_pid
> +                    self._notify_lock.notify_all()

Perhaps we could simplify this even more by not trying to reacquire the lock once _notify_ready=True and _notify_leader_pid not None, but that doesn't need to happen in here.
