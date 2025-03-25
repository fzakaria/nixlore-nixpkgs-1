From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Tue, 25 Mar 2025 12:31:23 +0000
Message-ID: <386060.c2751104589@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2751104589
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just attempted to run these tests, but they fail for both incus and incus-lts.

e.g. `nom-build -A nixosTests.incus-lts.appArmor` fails with:

```
vm-test-run-incus> machine # [   14.128120] incusd[970]: time="2025-03-25T12:28:51Z" level=warning msg="Per-container AppArmor profiles are disabled because Incus is already protected by AppArmor"
vm-test-run-incus-lts> machine # [   15.558081] (udev-worker)[1028]: Network interface NamePolicy= disabled on kernel command line.
vm-test-run-incus-lts> machine # [   15.788443] incus-preseed-start[1013]: Error: Failed to create local member network "incusbr0" in project "default": Failed to run: apparmor_parser -rWL /var/lib/incus/security/apparmor/cache /var/lib/incus/security/apparmor/profiles/incus_dnsmasq-incusbr0: exit status 1 (AppArmor parser error for /var/lib/incus/security/apparmor/profiles/incus_dnsmasq-incusbr0 in profile /etc/apparmor.d/abstractions/base at line 21: syntax error, unexpected TOK_ID, expecting TOK_MODE)
vm-test-run-incus-lts> machine # [   15.795242] systemd[1]: incus-preseed.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-incus-lts> machine # [   15.796353] systemd[1]: incus-preseed.service: Failed with result 'exit-code'.
vm-test-run-incus-lts> machine # [   15.797708] systemd[1]: Failed to start Incus initialization with preseed file.
```

I was hoping to get this merged so I can refactor the tests into `runTest` modules, but I can wait if you can take a look. Thanks!
