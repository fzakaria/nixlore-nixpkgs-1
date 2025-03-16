From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Sun, 16 Mar 2025 01:26:35 +0000
Message-ID: <372979.r2688480944@nixpkgs.nixlore.dev>
In-Reply-To: <372979@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#pullrequestreview-2688480944
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test passes, and tested again rebased onto latest staging.

I did notice a few odd things:

1. There are i686 stdenv things in the closure of the test!
2. There are musl things in the closure of the test!
3. The test ends successfully, but in the last messages on screen is 

> ```
> vm-test-run-systemd-ssh-proxy> virthost # [   30.559645] systemd[1]: Failed to start SSH per-connection Daemon (PID 1077/UID 1000).
> vm-test-run-systemd-ssh-proxy> virthost # [   30.560918] systemd[1]: session-1.scope: Deactivated successfully.
> vm-test-run-systemd-ssh-proxy> virthost # [   30.563206] systemd-logind[728]: Removed session 1.
> ```

I didn't debug further.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
