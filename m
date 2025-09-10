From: "elbaro" <elbaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor is broken
Date: Wed, 10 Sep 2025 06:59:15 +0000
Message-ID: <347490.c3273579438@nixpkgs.nixlore.dev>
In-Reply-To: <347490@nixpkgs.nixlore.dev>
References: <347490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347490#issuecomment-3273579438
X-GitHub-Login: elbaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The profile from the `apparmor-profiles` package uses `/usr/lib/..`. Does this work for NixOS?
```
# This profile allows everything and only exists to give the
# application a name instead of having the label "unconfined"

abi <abi/4.0>,
include <tunables/global>

@{chromium} = {,ungoogled-}chromium{,-browser}

profile chromium /usr/lib/@{chromium}/@{chromium} flags=(unconfined) {
  userns,

  # Site-specific additions and overrides. See local/README for details.
  include if exists <local/chromium>
}
```
With a hardened kernel, I still get this error:
```sh
❯ chromium
[2467:2467:0910/155500.761671:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/qm8m9fbx87fpgkjdyaxhxlj4lbmx9wpz-ungoogled-chromium-139.0.7258.154-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.
fish: Job 1, 'chromium' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
