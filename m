From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Wed, 23 Oct 2024 13:48:39 +0000
Message-ID: <340136.c2432266380@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2432266380
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a solution for the systemd service race condition.

As there is apparently no built-in systemd mechanism to pause certain services for the time another one runs, workarounds need to be employed. One way is to execute `systemctl restart ...` in `ExecStartPost` or `ExecStopPost` (see e.g. 156884bbabfc), but these require root privileges and are prone to races, especially in combination with `Conflicts=...`, where a (for whatever reason) premature restart of a conflicting unit causes the invoking service to be *canceled*, with systemd being very loud and unhelpful about it in the cli.

Another approach (thanks @Atemu) is to set `Conflicts`, `After` (needed?), `OnSuccess` and `OnFailure` to the service to pause. This works and in my testing has been perfectly robust, with the exception that systemd now complains with the warning `multiple trigger source candidates for exit status propagation (myservice.service, myservice.sna94.uni-tuebingen.de.service), skipping.`. So systemd dislikes that both success and failure trigger a restart, but in this case it should be fine and not do any harm. In my testing this has been a much better experience that the `Exec*Post`-stunts.

With these changes (56f61e387722) I also don't need to touch the pre-existing `ExecStartPost`-code anymore, so I reverted my added bits there.
