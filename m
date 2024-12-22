From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.7.3 -> 0.7.4
Date: Sun, 22 Dec 2024 20:44:56 +0000
Message-ID: <367446.c2558593304@nixpkgs.nixlore.dev>
In-Reply-To: <367446@nixpkgs.nixlore.dev>
References: <367446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367446#issuecomment-2558593304
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting:

```
Dec 22 21:42:53 korz-tech mautrix-signal[440803]: runtime/cgo: pthread_create failed: Permission denied
Dec 22 21:42:53 korz-tech mautrix-signal[440803]: SIGABRT: abort
```

I think the mautrix-signal module's systemd settings need adjustments.

Another note: libsignal-ffi should probably move to `useFetchCargoVendor` instead of updating the Cargo.lock. But to not cause conflicts with the backport for 24.05 it might be best to just wait until the next update for that change (`useFetchCargoVendor` has been backported to 24.11 but not 24.05 I think?).
