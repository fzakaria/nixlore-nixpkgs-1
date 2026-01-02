From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Fri, 02 Jan 2026 18:23:52 +0000
Message-ID: <378535.c3705981824@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-3705981824
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the link I sent above was misleading. The timeout above is used in the context for waiting for job completion, which is not what we're concerned with here. The timeout you're running into is while waiting for the method call `RestartUnit` to finish. For method call timeouts, systemd uses (by default) a [timeout of 25 seconds](https://github.com/systemd/systemd/blob/8b4278d12ec55cc3f96764bc8197e1055fbb6d3f/src/libsystemd/sd-bus/bus-internal.h#L312). I've made a [PR](https://github.com/NixOS/nixpkgs/pull/476324) to make our usage consistent with that.
