From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.4.6 -> 1.4.7
Date: Mon, 04 Nov 2024 04:28:49 +0000
Message-ID: <352349.c2453807403@nixpkgs.nixlore.dev>
In-Reply-To: <352349@nixpkgs.nixlore.dev>
References: <352349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352349#issuecomment-2453807403
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that this broke the test.

Just checked logs

on aarch64 most tests passed, "tracee" failed.
on x86_64 tracee failed before the rest of the tests ran.

Unfortunately tracee doesn't even build as of master (without this libbpf update), so this is a bit silly to require it for libbpf updates...
For this minor update there really is no reason not to accept this PR, except for the reason above that it looks like churn to me if we'll bump to 1.5.0 immediately afterwards.
For the 1.5.0 it'd make sense to check other dependant packages (e.g. knot & others) didn't break so we probably would want to fix tracee (or temporarily remove it from libbpf's passthru tests)

cc tracee maintainer, @06kellyjac - heads up it doesn't build anymore.
I assume https://github.com/NixOS/nixpkgs/pull/353550 would fix it? didn't check, ofborg still running on it as it's very recent.
